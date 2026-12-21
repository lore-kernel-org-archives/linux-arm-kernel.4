Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41550606A33D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 21 Dec 2026 13:36:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PRW9UufP;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EnF5uIsE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=P9NloOO5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=x2x9zx4XieLgoB0+Gf0xxhUimvHAVkBewXTheEjQt5A=; b=PRW9UufPQWKCAm
	ytiNOw92+CXN2+WDRtxH6mP8QbnPP91COMfcqGhUWqjzGtd2GlnjA+58mqaJFb+I4qRUdDEDt3XqL
	sjKQwhEw2IfxwScpuD+lM/vSGKvRbzXqazdGHulhwO7KiLXxaSNR0ReumAdzm2XAjWbmf36YKroXr
	MUcAsz40jzBgZ1ReFsdm118Fa8v8+nphY/V0+rmswr4VM4ZkR3W9fyCUirMJd4zHtMB4tcXx2eolN
	Q0iaXzpjzBZqfPM9ZFeXSpr0nBd2lm1gLkTAo5V6QUAOjFfx9nWHfIp/O590HTU7GK6vzr/i3nHqd
	D/1gemwh2zJ8AxFYYazw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdYh-000000089rX-1tEO;
	Mon, 21 Dec 2026 13:36:11 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfdYa-000000089pS-0NcG
	for linux-arm-kernel@lists.infradead.org;
	Mon, 21 Dec 2026 13:36:06 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBV2xm345608
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 13:36:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	x2x9zx4XieLgoB0+Gf0xxhUimvHAVkBewXTheEjQt5A=; b=EnF5uIsEJT2ZxBlr
	1P8iQzoCh2NOkv83yT4klnzF3SfN/evXC+9EvDtkBB05aXGlE0N4MgthYn1S2+s+
	Ovu0c5iMnR/k24r3QYIviYgA8fREZ3fcVi+oCq4HO6KO1oBWZJJxlEzY9pp2oPuI
	BWBJS4jcG69PTvjslskCJRaiTuhpqj6Z8JrAtnwmLE73J6hg7pRKfolgTfTWFq/R
	LU744m+AglSHM7HAGQaQ6DslC345sq65YkxQyaEp6RD4iYdJoSXNO86y3bynlD/d
	6WWFb1CsM4EnAj7krvjIiEQuYmcsQKMuPL/9DiabuAyWeSZFYswznjt349JEOfw4
	N3S/sA==
Received: from mail-ua1-f69.google.com (mail-ua1-f69.google.com [209.85.222.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq2nu0gjq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 13:36:03 +0000 (GMT)
Received: by mail-ua1-f69.google.com with SMTP id a1e0cc1a2514c-9a35c508123so15573241.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 21 Dec 2026 05:36:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797860163; x=1798464963; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=x2x9zx4XieLgoB0+Gf0xxhUimvHAVkBewXTheEjQt5A=;
        b=P9NloOO5oA09HZeRw2m7R5v/zveIDtvf7fdMz8HW5H15JD572V27xROkbiVgkWL0dC
         ayeANRVvba2Rb0b9QUbJMw6BSFsysL7G9OxIyJ+GeE70dRUr1cqdMo9ZhYjO/gjyBtVp
         t2Q6w2yeDFb4FwPwUlVejnE7jtizo9r0ATdCTUpgmQEwXpaEWUO6Z1DauKYb32KyEir8
         NbuC8OtTZQ39rAEv90LuZ77izlzCrxKFsJ7ydUHwInEiykdGYNuk03iUVhta10GNk0MW
         w+K4iozY76zTRRx9eQQkGE14J8kOCzCCgmtCS6C4gGSAITcyaCMB5UPvsCV/UVQsl+UP
         5VmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797860163; x=1798464963;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=x2x9zx4XieLgoB0+Gf0xxhUimvHAVkBewXTheEjQt5A=;
        b=Rasuvq8zpc1EpaxL+6EFZ464KBOPNXSHZLH0bSe7XoodIHABPUN5TcqOuRojZ+5jWk
         r/FhsXbbs1caGWaAqLVGdcGIsCRDKTyCOdR0PA3NEJJnOJmKn/Ob3wSF2KG7lPJZGekF
         RmtNL2XYiQETsr6BHB9lMT7Yrlzt5hBDJmGgPYVxdHYDr5NwyWNq3UChDb5FIBTfy23E
         Ixwvgbl/VdqNW2yRX6vqr08gQ8MS2Nr5QtSw8RDJRvlCZb8u7bP+6HapgH31KZ9YnBMD
         sJSExP2VZ/VyUrm/3KG0XBsFNfqlbmGY1CxEmOF2A7Q7uexhMQTX0enJtwDWkDWzekL1
         6kcw==
X-Forwarded-Encrypted: i=1; AL+hErGudM/8sCK+3R72drP63l2U9wPjuob0ryxXuujeNd4lyDms9uqIaCBRyyKF8CW06vMA0OC+XLjaAt086OO+S5mG@lists.infradead.org
X-Gm-Message-State: AB4q+uGtA7g4JwXlftY5Rp0lc6TyABxNTxZlFxFSRApfULRwAjvCgRCf
	63UN/XHrYPibrk1tFt1DHVzaZgQ7/MYg5xZaocWbpSbI6k9Igj98ErDnzTOYly9X+h/fDYWn3RB
	nddCCkVnPWZVG5/m2qqlGDTviCj/mUGplWx/qYM0JWEOI226RQMQ9wBwQevGO8HAhxUbtS4fi7+
	bONA==
X-Gm-Gg: AZFdTZdr2uHwpFoQBuqZ5LPzUlw6hDailtU5VV9LCnBgFoD84fSiqMb4bVy/JPVEv3o
	inh/DjzA7Bz+rxUk3waDjOSV2SWq68QjbxI45HDBLeAi3KCFn45gXOB/cFpH4t/lWbuHNdiEQMo
	glkQuKr5JuyCTfbd8qllR6RkcNkLdBS2bAswaHQ4iUVEo1rXBqY4KRtQ+5lLktVUR4FWD1e+F59
	d/Bhi1xoZncFZl2hCUyIKHftgDwm3thf9qgyXrDtKAYZMBT2lvG4KFZFMPjSv/jtzsMBMjNomAK
	9JnMT9gG4CZz3PFMiRIstjVQxd5M8cXWmva63MB7cHfOSzebVVsOnEcRLeTfI/+b3X43pdVam5m
	tP/UnB10P3joHdphu2pbBoXT2R/NQWw3Vpwbr8fYsg0+vl5Wi/ieG4Ky0CqpJ7fGpo8YQqmZiVn
	i4H8TX/w==
X-Received: by 2002:a05:6122:4a1b:10b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f1d8796909mr1932192e0c.0.1797860162620;
        Mon, 21 Dec 2026 05:36:02 -0800 (PST)
X-Received: by 2002:a05:6122:4a1b:10b0:5f0:4838:5672 with SMTP id 71dfb90a1353d-5f1d8796909mr1932170e0c.0.1797860162233;
        Mon, 21 Dec 2026 05:36:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a632c41sm174252866b.52.2026.12.21.05.35.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:36:01 -0800 (PST)
Message-ID: <35faf52a-1c51-464f-8f1e-dda3689db0ba@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 14:35:59 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] arm64: dts: qcom: monaco-arduino-monza: Add camera
 reset pinctrl
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Frank Li <Frank.Li@nxp.com>,
        Sascha Hauer <s.hauer@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Fabio Estevam <festevam@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>
References: <20261218-monza_sensor-v1-0-b2bc4891c1fc@oss.qualcomm.com>
 <20261218-monza_sensor-v1-1-b2bc4891c1fc@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-monza_sensor-v1-1-b2bc4891c1fc@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX/aluX6TX4EtT
 lyo5VdtHdFPLAYpxdcX6UHV0Y2dtHhPSsi/Zw5PROjU4Ovxx9SepI+8wSEezuB5wBgbDe8KnJ1/
 edihjaKnb3T8aGBzB763Crol7+kl4WDXfaZcMMtLeW2GgMYpYSl22QC+pJwgWIdEcWqY04oJHUI
 Ifgomi0wT5NiEmKTabAOCXyw+CFvqWbdVm+WoKcBURAAv+6ZEg9iQeO32FyfqH+kGZVZ+abm7Fs
 HOtSsYYw7AQ89owSGPhGuJhRMJY8tDLF+rar0cUw9+ZbC4gUt85RLtkpNCmeSgQo//ScmmoNYXf
 kyiOlQ5enfMKke+3ThFAczRkMLyQtT8NZgdwa9Yn/yass3bx5YP5ACKi0SZLMykXnq+b73JMP3L
 cDF9TYrkFagQAsKRVsrzVUHcfRVluO/fjV9y9PEOi7w/kmYCwXGn5O6wIDuqZ2WItaO5h+0aWrx
 vkGx3a27oFjLK8ZZlvQ==
X-Proofpoint-ORIG-GUID: AUm-T_RfvqibD0Lq4l2SbAk9ThPn_2qQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMiBTYWx0ZWRfX3RGYysVhB3Ic
 n/eX3Vbwzf+gAhB1wc1qsm8+JPgxp/KPswTPcG6YpfFkHIrQoDKSrKlFl+m8KsAbQUXq5bjrYf3
 Lap/PSgHUzYju41hkyE+5HCn3QtBJUc=
X-Authority-Analysis: v=2.4 cv=XaccX455 c=1 sm=1 tr=0 ts=6b292b43 cx=c_pps
 a=UbhLPJ621ZpgOD2l3yZY1w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=SlmTgtfvocr4oP7HvWAA:9 a=QEXdDO2ut3YA:10
 a=TOPH6uDL9cOC6tEoww4z:22
X-Proofpoint-GUID: AUm-T_RfvqibD0Lq4l2SbAk9ThPn_2qQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 spamscore=0 phishscore=0 suspectscore=0
 malwarescore=0 lowpriorityscore=0 bulkscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210032
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261221_053605_319691_82C45F72 
X-CRM114-Status: UNSURE (   9.77  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
X-BeenThere: linux-arm-kernel@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: <linux-arm-kernel.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-arm-kernel/>
List-Post: <mailto:linux-arm-kernel@lists.infradead.org>
List-Help: <mailto:linux-arm-kernel-request@lists.infradead.org?subject=help>
List-Subscribe: <http://lists.infradead.org/mailman/listinfo/linux-arm-kernel>,
 <mailto:linux-arm-kernel-request@lists.infradead.org?subject=subscribe>
Sender: "linux-arm-kernel" <linux-arm-kernel-bounces@lists.infradead.org>
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/18/26 7:40 AM, Nihal Kumar Gupta wrote:
> Monaco Arduino Monza exposes three flat camera connectors, each with a
> dedicated camera reset line.
> 
> Add pinctrl states for the three camera reset GPIOs so camera sensor
> overlays can reference the board-level reset pins.
> 
> Signed-off-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

