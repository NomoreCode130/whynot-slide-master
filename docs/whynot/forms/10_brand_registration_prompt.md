# Slide Master 브랜드 등록 프롬프트 — Team WhyNot

## 브랜드 등록

~~~text
Slide Master 저장소(이 whynot-slide-master 폴더)에서 create-brand 워크플로우를 실행해 줘.
제출 폴더는 [brand_source 실제 경로] 야. (이 저장소에는 등록이 이미 끝나 있어 다시 할 필요는 없음 — 브랜드를 고칠 때만 사용)
브랜드 ID는 whynot, 표시명은 Team WhyNot(팀와이낫), 주 용도는 아웃도어 탐사팀의 활동 브리핑·운영 안내·세미나 발표야.

공식 기준은 references/design_guidelines_v1.0.pdf(v1.0)야. SVG의 직접 추출값을 원본과 대조해 줘. 근거 파일·위치를 적고, 직접 추출은 fact, 시각 추정은 approx, 내가 채팅에서 지정하거나 확인한 값은 user로 표시해 줘. 값이 충돌하거나 중요한 정보가 빠져 있으면 한 번에 묶어 확인해 줘.

공식 서체는 Pretendard · Space Grotesk · IBM Plex Mono 3종이고, 실제 적용도 3종 그대로야(Pretendard 고정의 예외). 
로고 사용 방식은 cover-only야. 승인 로고는 원본 확장자를 유지하고, 그래픽은 images/, 전용 아이콘은 icons/에 배치해 줘. 존재하는 자산 경로만 참조해 줘.

.claude/skills/ppt-master/templates/brands/whynot/templates/design_spec.md를 생성하고, 같은 브랜드 ID로 brands_index.json을 갱신해 줘. 레이아웃과 고정 배치 규칙은 forms/08을 별도의 create-template 작업용으로 남겨 줘.
~~~

## 첫 PPT 제작 요청

~~~text
[원자료 실제 경로]로 [목적·독자]용 PPT를 만들어 줘.
브랜드 작업공간 루트는 .claude/skills/ppt-master/templates/brands/whynot/ 야.
~~~
