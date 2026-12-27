# AFTERGLOW HERO — 오브젝트별 수정 안내

## 역할 분리

| 오브젝트 | 관리하는 내용 | 주요 수정 이벤트 |
|---|---|---|
| Obj_game | 진행 상태, 스테이지 생성, 대사 데이터, 저장/불러오기, 생성 도우미 | Create, Step, End Step |
| Obj_player | 체력·에너지·입력·이동·웹·공격·피격 | Create, Step, Draw GUI |
| Obj_enemy | 적 공통 AI, 체력, 공격, 처치 및 정리 | Create, Step, Draw GUI, Clean Up |
| Obj_enemy_melee / ranged / drone | 적 종류 구분, 공통 부모 상속 | Create |
| Obj_boss | 보스 체력·페이즈·공격 패턴·표시 | Create, Step, Draw GUI |
| Obj_projectile | 개별 탄환 이동·충돌·수명 | Create, Step, Draw GUI, Clean Up |
| Obj_pickup | 개별 아이템 및 구조 대상 획득 | Create, Step, Draw GUI, Clean Up |
| Obj_effect | 개별 효과 입자 이동·수명·표시 | Create, Step, Draw GUI |
| Obj_world | 배경 및 플랫폼/고리 시각화 | Create, Draw GUI |
| Obj_platform / Obj_anchor | 플랫폼 충돌 자료 및 웹 고리 위치 | Create, Clean Up |
| Obj_hud | 전투 정보 표시만 담당 | Create, End Step, Draw GUI |
| Obj_ui | 메뉴 입력, 대화창, 일시정지, 결과 화면, 커서 | Create, Step, Draw GUI, Clean Up |

적·탄환·아이템은 더 이상 배열 속 구조체 하나만으로 존재하지 않고 각각 인스턴스로 생성됩니다. Obj_game의 enemies/bullets/pickups 등 배열은 충돌 대상 조회와 인스턴스 참조 등록을 위한 목록입니다. 각 개체의 시뮬레이션은 각자의 Step에서 실행합니다. 캠페인 및 생성 로직 자체는 Obj_game에 유지했습니다.

## HUD를 별도로 고치기

1. Asset Browser에서 `06_Interface > Obj_hud`를 엽니다.
2. **Variable Definitions**에서 다음 항목을 수정합니다.
   - `show_player`: 체력·에너지·점수·구조 인원
   - `show_mission`: 미션 카드
   - `show_boss`: 보스 체력
   - `show_controls`: 하단 조작 및 지원 쿨타임
   - `show_notifications`: 알림
   - `player_x / player_y`, `mission_x / mission_y`, `boss_x / boss_y`: 카드 위치
   - `notice_y`, `controls_y`: 알림과 하단 안내 높이
   - `panel_opacity`: 패널 불투명도
   - `smoothing`: 게이지 표시값 보간 계수
3. 색상·폭·높이·미션명은 **Create**에서 수정합니다.
4. 요소 배치와 그리기 방식은 **Draw GUI**에서 수정합니다.

기준 캔버스는 960×540입니다. 배치값은 이 가상 해상도 기준입니다. `show_*`를 끄면 표시만 사라지며 체력이나 점수 계산은 바뀌지 않습니다. HUD는 플레이어와 보스의 실제 상태를 읽을 뿐 그 값을 변경하지 않습니다. `hp_display`, `energy_display`, `boss_display`는 애니메이션용 표시값입니다.

HUD는 Obj_game의 초기화에서 한 번 생성됩니다. 중복 표시를 피하려면 Room1에 Obj_hud를 추가 배치하지 마세요.

## 플레이어와 적 수정

Obj_player의 Variable Definitions에서 move_speed, jump_speed, gravity_force, energy_recovery, invulnerability_frames를 조절합니다. 공격력·사격 간격·지원 효과는 Obj_player의 Step에 있습니다.

적 종류별 Create에서 kind를 지정하고 부모 Create를 호출합니다. 공통 행동은 Obj_enemy Step에서 kind별로 분기합니다. 따라서 완전히 별도의 AI가 필요하면 해당 자식에 Step 이벤트를 추가하여 부모 동작을 대체하거나 event_inherited()로 확장하세요.

보스는 Obj_boss Create에서 공격받을 때의 처리와 시각화 메서드를 만들고, Step에서 단계별 패턴을 처리합니다. 최종 보스 2페이즈 전환도 보스 내부에 있습니다.

## 월드와 룸 편집의 범위

Obj_platform과 Obj_anchor는 Room1에 배치된 실제 캠페인 지형입니다. Asset Browser에서 Room1을 열고 Stage 1~4의 Ground, Platforms, Web Anchors 레이어를 편집하세요. 레이어 이름은 스테이지 선택에 사용되므로 `Stage1_…`부터 `Stage4_…`까지 내부 이름을 유지해야 합니다. 플랫폼 이동·크기 조절은 충돌 지형에도 반영되고, 앵커 이동·추가는 웹 이동 지점에 반영됩니다. 자세한 사용법은 `ROOM_LAYOUT_GUIDE.md`를 참고하세요.

적 조합과 아이템, 체크포인트, 보스 시작은 Obj_game의 `ag_stage`에서 관리합니다. 각 일반 스테이지는 고유한 기본 적 조합과 지원 조합 배열을 사용합니다. 스테이지 레이아웃을 추가할 때는 이 배열과 룸 레이어 이름도 함께 갱신하세요.

## UI 이미지

새 배경은 `datafiles/ui_title_art.png`입니다. 프로젝트 Included Files에도 등록되어 있습니다. Obj_ui Create에서 읽고 Clean Up에서 해제하며, 타이틀과 결과 화면에 적용합니다. 주인공은 원본 스프라이트를 겹쳐 그려 외형을 유지합니다. UI 문자는 생성 이미지에 포함하지 않고 실제 텍스트로 그립니다.

## 확인 순서

1. YYP 열기 및 컴파일
2. 새 이야기 → 오프닝 넘기기/건너뛰기
3. 이동·점프·발판·웹·사격·근접
4. 적 3종, 아이템 획득, 보스와 충돌
5. 체크포인트 저장 → 타이틀 → 이어하기
6. 사망 후 재시도 / Esc 및 마우스로 일시정지·재개
7. HUD 표시 스위치와 위치 변경
8. 4개 작전, 최종 2페이즈 및 엔딩

정적 점검 결과와 실제 엔진 테스트 필요 항목은 VALIDATION.txt에 있습니다. 정적 배치 참고도는 UI_LAYOUT_REFERENCE.jpg이며 게임 실행 화면이 아닙니다.
