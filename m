Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A61EC606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 12:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MyQ6G2I4;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gR72rPiw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cCAkOvbS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=b+4X+qlnsv3oFkvvmidE5g/6ri6HbrYf927SXsuJJ0Q=; b=MyQ6G2I4tJdBKY
	eBl1LlqCtoZwg9FYvftvqz12irl6YXw5Pw5L1KS4SGAAAEwf71AclnLrdyB6Oq/uMOWE0VW94++3G
	gNPL3cw5BGOekxGovd9+DorUVXf65o70EaAVwGbhnPyfqJvQZCfTxUHS8nxjU2ttkhq9Jjj3v/Z7o
	FIQezWyZuzkvx0iBExdtRdLhbZ0+Q6dn+NOXNV4W/BeFTjbVdUbttDwGX3A+O04IE96Stebaxn0Th
	tjJjGzHoRGmZW3/McEfyNeCW/qpcFV9K191Ci0tbf4CFVwc91Heq3Gqkd+mXSk+9XzbAUIjO52ViS
	7NdJssVP3ADHiJxihMvA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNEx-00000007pCp-0izG;
	Tue, 01 Dec 2026 12:45:47 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNEt-00000007pBx-1xXS
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 12:45:46 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQOcn1483733
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 12:45:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	b+4X+qlnsv3oFkvvmidE5g/6ri6HbrYf927SXsuJJ0Q=; b=gR72rPiwvP0FCT9p
	WnHyNS4/Eiw6VVkGj9KQbfx+ylERA8cJdnNnN32pIGJtY6+8p7jF7fWp0dVeJxYl
	EbIuDsv96k51c6ievpdYw28etOPTPWfo8cc2NhCaeM6h6D8m6vkbbj2a/2YQgitv
	qPbSx/fCREiu4uv2CJ1fSFKoTnuEGgs0s1E3hOAWXTeKwRFnOnsoOx6R1LpIouno
	VGkL00OE3TMuV71mN7C8UNXGQf+XK9s1DSuDb5CwaLQjZ0McdM6PYAj41Wymev8U
	v5m+fCgVKkEQkJxWOEPFfRlgRpw4bysYZLVJEw/UJvtmhR4dSfbVQFKfAmOC9Cdm
	dtIR3g==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4svea-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 12:45:42 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94965dfec53so108838785a.1
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 04:45:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796129142; x=1796733942; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=b+4X+qlnsv3oFkvvmidE5g/6ri6HbrYf927SXsuJJ0Q=;
        b=cCAkOvbSuExpESLk2yk+gXB7OwqwTA+eUPYMoYWNypXS0Q7teS58EgvVhnRoC02CUv
         MMUU+FqxQBNmrQ0yaUmWpPesaaWqTa0HEl8Vp4Tg2/OD8m0m2ZRBarfjJTw1CQnvd6YX
         hd47pskQB6Mv3Rqpjb/YOUrpfZEWfgslXumvMhdQ/hBK7kAtD1aZn88uWThf5o5ZnZxN
         JMmQQcrgkbPSHclC13lCX7A9FKPhTh/a080RS6f1bG+OZSeH9MxE0/8q4ZGN/ttITOnY
         yGOtXlOOqywpigXrzKGXjOhlFIF8bwTJpqMA5+DqNC6cAcEAOmwSJq1hlv8DivSlVYIP
         J+8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796129142; x=1796733942;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=b+4X+qlnsv3oFkvvmidE5g/6ri6HbrYf927SXsuJJ0Q=;
        b=kyYTL0OTpXaf/5SEBU9FbHMhw2k180moLC7N2HuiQFe61QujV+KuyzCtCNb36hHCQU
         lWV4bhElhO8thh5+01KA0VnEpBK+TeZBLe0gHCwQ6B11ZySs9mYFT7O1HvdLvSJcK08x
         wato78JXY5zRzW/8+visuJx8rD1LdrZItPN0pLuJJPBAxhPVsFZrUu5Bu+X/Kfahf3qu
         Kzcvbgo5MQTU1ZX52LyFeMDH7rjblt8Dwx+bC00Rh3YghxeLBgBHeYecCdofIQMvKtNW
         mANR2R8s8f/WTvHmnX3lt9tmwzbvRG6sbfOZswCDu+1pZ6JLSqgJ+nE46qYWovJOXrpH
         w8aA==
X-Forwarded-Encrypted: i=1; AL+hErFVO3MCOReMtBUrzU5GCJ0WCp7Xjo0kCd6XjSGAjhnXf2hrWMM7Y+b49cdXYu2O/3O7wNvsAjEHogA7+oDp7tOE@lists.infradead.org
X-Gm-Message-State: APuU4Z8C+aPtn2fzIypOqkdQgvfHoe9Ab3Oas+Zks4KrkeW0YiI0TDUb
	d5NpC9wgHn31qLAyew3dY+fCG4KuIj8R1jCkFKMvSOYTZIQOtMnS219iirFNuzC2oALlXLLyLDj
	JXV3Uy+jrnScdyEocRBBz2DXN9ZAYGgvxmdsVsBDjT9U9Qoa3dzRDx3t9rOO0Uyil4uVhkukCZE
	Qqvw==
X-Gm-Gg: AZFdTZcnAWUepVGwj/griuzsUpsYjfzmoRe+1DSyzHleLVrKUAJy11Bu4+NPdizmFsW
	NHk8c9X74tppcv7oZDiovA7bsQbeVHS894DpGZJpSDThbXjkzqHPxyqvg49PWucF6x8UHYeH9Na
	cdFsVy+YIH0rNt2GpIen5VOvvV20HlTKxdWAROCJdPXGEqL3bGjRnE3okRI6U7o+36gj4VuBoFD
	GcOF0KihHO4ApfOQZc9Qfyy9qsFD80jhPPBCWDWB4ik1keecp55+hnoMMuQY20ow0tIjC7/MN52
	eBerVdS97k9ju6mzViIBCp2YxwoTSr/CgLzMBHyCQWt+/DzB103TmO4625gqwAnlSlI50ZWwR/D
	D/8YbnPT/958a76jWFyBFewwzQubXHtHsw7/Rb0QEYcDzNPQZkzUmZRWj11qdn15QLA6ABQ==
X-Received: by 2002:a05:620a:6e92:20b0:94a:5607:e1b1 with SMTP id af79cd13be357-94a5607ebabmr339807685a.0.1796129141575;
        Tue, 01 Dec 2026 04:45:41 -0800 (PST)
X-Received: by 2002:a05:620a:6e92:20b0:94a:5607:e1b1 with SMTP id af79cd13be357-94a5607ebabmr339804285a.0.1796129141107;
        Tue, 01 Dec 2026 04:45:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bc0d3578c9sm1952762a12.15.2026.12.01.04.45.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:45:40 -0800 (PST)
Message-ID: <3944e781-fe8f-4b1b-8a13-e88b5f7322dc@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:45:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/7] arm64: dts: qcom: eliza-evk: Add AUO G133HAN01 LVDS
 overlay
To: Vishnu Saini <vishnu.saini@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>,
        Pavel Machek <pavel@kernel.org>,
        Griffin Kroah-Hartman <griffin@kroah.com>,
        Florian Fainelli <florian.fainelli@broadcom.com>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-leds@vger.kernel.org,
        linux-rpi-kernel@lists.infradead.org,
        linux-arm-kernel@lists.infradead.org, venkata.valluru@oss.qualcomm.com,
        Jessica Zhang <jesszhan0024@gmail.com>
References: <20261127-eliza_disp_all-v1-0-a18be7f65fd4@oss.qualcomm.com>
 <20261127-eliza_disp_all-v1-5-a18be7f65fd4@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-eliza_disp_all-v1-5-a18be7f65fd4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX3OpPEnC1kbne
 wCil2zY5rojEAEFQTr3EQhNt4QcarsPW8RucSbVfDRtvVNjw6rLmd5AXqcsJoNmSBqTkPC9shnf
 ndRDNppdSf+vblx/SDyFr7McQiOOU31kOvtNIafvvpUSB5UumiRdIvdNmBo/qgzXmF3UwalJf6a
 XBJcqPLoEjaRrqP/bFg+i2AaoUPE7RnTTsgAq1mMNUp/E5FOy4GMUFJhXoTFnPnbbif27J+2Ttu
 ays+xd7rVsqrJQxhrfUq8GndchJaTzHZubL/sEl/cn7qy6WieIOuQH81O5HUJ/YPoOCFIgMp7X3
 LPYdhw+hCJhU+haBdzjrCI0wloovvmGFGOW902ZSFNTTZ4bmDJU7AfzCcHISbTs+GbBfGZlNLX9
 5r0MsgEH0kuv+QAQgunLkMxDHdzYC+3Bhjwgs5qdLj7I9bBIEzExQX4tPXHioQsqd2PMzl08ut2
 d6t8CQ6cVGr3NBEQZmQ==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0ec176 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=uD3qRHRxFKUBt5stC0cA:9 a=QEXdDO2ut3YA:10 a=zgiPjhLxNE0A:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX1FV7cXAw5lf7
 lY4lIOcX6E/iiH+qykY5jbKIJCVXN53T55bPBN5K1mEd7YojKrHrTwElaKIXypOza8e1WaevKDX
 LWYOr2bafHHtOebcYKDAchuiOHCQfK8=
X-Proofpoint-GUID: VeFn8hSHTn2W7aOtK0huFGF_1UunrCIi
X-Proofpoint-ORIG-GUID: VeFn8hSHTn2W7aOtK0huFGF_1UunrCIi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_044544_664548_E377D0E3 
X-CRM114-Status: GOOD (  13.74  )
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/27/26 9:49 AM, Vishnu Saini wrote:
> Add a DT overlay for Qualcomm Eliza EVK to enable the AUO G133HAN01
> LVDS panel on the DSI0 B2B connector.
> 
> The LVDS daughter card uses an SN65DSI84 DSI-to-LVDS bridge on I2C4 and
> shares the display bias, reset and interrupt lines with the base HDMI
> path, so the overlay disables HDMI and connects DSI0 to the bridge.
> 
> Add the PM7550 PWM node used for the LVDS backlight PWM output.
> 
> The LVDS DSI0 B2B connector path expects SW3.5 to be off.
> 
> Signed-off-by: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
> ---

[...]

> +&{/} {
> +	backlight_lvds: backlight-lvds {
> +		compatible = "pwm-backlight";
> +		pwms = <&pm7550_pwm 3 100000>;
> +		brightness-levels = <0 255>;
> +		num-interpolated-steps = <255>;
> +		default-brightness-level = <153>;
> +		enable-gpios = <&pm7550_gpios 2 GPIO_ACTIVE_HIGH>;
> +		pinctrl-names = "default";
> +		pinctrl-0 = <&lvds_bl_pwm>;

property-n
property-names

in this order, please

Konrad

