Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C122606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 12:42:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mj2mQZs5;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KSKqkStv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W77zYRS6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=vjCDzW4BNYkrn295pRvy/QT2NykCj2j8IsBqOTCEkLg=; b=mj2mQZs5b2EBUO
	3KNY0g3JToJgnr6vhAeUnI0Rt9gQbFf06RNggpljquLdqEdeI8e61ztYWMeitErZ4p3pODuMMmvgp
	e0IH2PdXChB18Vbt3qMxf7iwoEFZRQ3gFa6mS2Q7WrLjYdFIKMlwpRr4YwtmS93o8N+y8esFkkKsd
	JWrnU/8n4/jwBte7FaoMIlQ6BrCimmifPS7epzC9RAyg2gROVRukZG+IfYG1Ucu9xsf9FxLMlcrWC
	ClfGpsaaOGNDJ33FfPPOPg1rT8b7HP6N+tHXKABxJZ6DuYwm3zFV3t9vKhXBb3frxhf0oimwMfDh4
	MNaMqLEUBIDDIydVbcxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNBU-00000007oOR-4BPh;
	Tue, 01 Dec 2026 12:42:13 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYNBS-00000007oMm-2Dmm
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 12:42:11 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQVVA2127954
	for <linux-arm-kernel@lists.infradead.org>; Tue, 1 Dec 2026 12:42:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vjCDzW4BNYkrn295pRvy/QT2NykCj2j8IsBqOTCEkLg=; b=KSKqkStvMBY+Z5xd
	fsp+yinA/0X2r9cOJS9g02FJ+S+g25R2bgJ2GjnzN7WauTbIN5zRQxj2vRStrIb4
	AbWLG9OWuoNbGB56XVFLjlz15jGVFE+oVxQ+oWFyNkUazIXq+o4Nf9oLcogd5ZPF
	5h8OihLiP+8tsVW4y7scc+76k5EIvuoUjKqUD5CrxPQGp7FbYuUbAQ4iM8omLFLd
	snu8mqW72C/+E/0WuOVPMBljmc1kZGif8OnveBWS7jjEUiaRAX7BT55Yt5b8jc6f
	Xne7gfQg4lvYmzZfjXkToQDGp9rIKz63FBC787ejPowAQdJqbFzTQmhLHgCYUiJH
	20kaBg==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke32rq4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 12:42:09 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5c9e0f047a6so443908e0c.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 01 Dec 2026 04:42:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796128928; x=1796733728; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vjCDzW4BNYkrn295pRvy/QT2NykCj2j8IsBqOTCEkLg=;
        b=W77zYRS6Bvc45q8FsPaG/c9WZ0lMwqQXO67j8ImTkDWUlIBd7fzm5pHyGdhaBLsbng
         NmP+Fdb/EXpBaMJt5CBFwNkJg0YKQ0xQj00h96GwUI3vJFaf9rQiznTkXm+EbbqAWcC0
         YPyBKoRBwn+mrXlEaj0g9WrhpPb3vpIbVSixbMVGWUNCtfkQpmEGJOjR9NetdAnXTs+g
         gdBPRjAuRuX7yseo3fHEKjOpRGiW7Sw5iAwKTyitmaoyw1Fr8wAoqDXjA5wnvY5MzSyc
         06tUwWiyKSro2F4EHFwpJlyoMQz8JCIq+IJqCJdbTpRB2WRlewNnf7j/ofC8WMVo0CHY
         T9Xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796128928; x=1796733728;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vjCDzW4BNYkrn295pRvy/QT2NykCj2j8IsBqOTCEkLg=;
        b=QqTq4x0TGVE98txde9t6hnc6o8dBHboo+NjqPGX45poDeId7tvlUBg4OU7zmZE6l6l
         lg3+4nESl16oixnkk3yyWabqwKXzGdQA9DbpiwummcPUJLjkJe0by429oxZGJENFYFaS
         zfLMra2TAM9u5t3LIFgCXMEinOwErULGLCwNpz4WKuwY99DOS2yASYHXnLEzFD1lxHui
         p2xiY1E2ZTh6oAKm2DfjEPTRCor5xp7nfrrqq9OBzof8l5/bnDCYohhJystC7nkaqSDj
         FrIrBlv8vf8EGMaA8gzh5FOBP2G84T09CcXnZ8vZt7PRKDQ4SjceIDkXJto5d6tayVtz
         L30w==
X-Forwarded-Encrypted: i=1; AL+hErHBK1DgoXgo+O9zg7B7852TrkxtwNVa97382ztua7DT0gjHBdVQSsCSBiuMaJj9ijE4Azk/3A/XDWa2nT50iWga@lists.infradead.org
X-Gm-Message-State: APuU4Z+GdMFTKIhHI6w6YtwZ3RUPMGTHLdMExBno7jxzCbSbVgc4CO+O
	0UNaB4PFwLHo/AxK90eogfQ2MCl6O2TENPHcnu+MIC3QS9OPGY3WFotOsu+VsZNMQFobwaG+mOd
	fxrXmAYjDbNALCBjrN1O7ZJK/x+3L24M4+hfWKfi5fpARag7ke4wa0ElSnYRDt7YmwsnynhDEMK
	UNJg==
X-Gm-Gg: AZFdTZdhcDBfi+X6XVZEnnK6cygTF2vSnIheaMyZhBnuONPTzdBv4e26lrv2/BN48Ki
	HEGpARd9M0HV7oFV8UvIaidkFVaJpkIulsubeViLxBOMGPRAvitg5OVhdv31pqMdCWUdH1Ty7Lx
	F6rqDJQSw0l9C8EpoBFWii3A906uK8R/ANKGyOjigFAYOAmPCu5YXO11lGM55pAJ0xcmQtietph
	39vo/oKLf+h39nteNz7cxKSctRrt+/aUhw6bFATubtk+u3qRoO8g0qQD71g2eiBrF0leeh8QyGH
	emUGmKoVyUoXVttOzkpuh1d2qRlWkHK6YSFvEzBSwC47Sb8rxe0IQUAWV2AzJZzJG7mzzLA+W20
	elbizFZisNv2B9uy7bmXvEi+TznnIWU+du/sJrFYfhA+AUa+3nrbcWlCjItJR+ADAKr0jcA==
X-Received: by 2002:a05:6122:6107:b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5ee8ae0f76bmr27190524e0c.2.1796128927920;
        Tue, 01 Dec 2026 04:42:07 -0800 (PST)
X-Received: by 2002:a05:6122:6107:b0:5ec:e6be:d626 with SMTP id 71dfb90a1353d-5ee8ae0f76bmr27190509e0c.2.1796128927404;
        Tue, 01 Dec 2026 04:42:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51a161e387sm745302566b.47.2026.12.01.04.42.04
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 04:42:06 -0800 (PST)
Message-ID: <8a09362a-9af9-4bbf-9f79-0d9e0b97e9a6@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 13:42:03 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/7] arm64: dts: qcom: eliza-evk: Enable HDMI output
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
 <20261127-eliza_disp_all-v1-1-a18be7f65fd4@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-eliza_disp_all-v1-1-a18be7f65fd4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: I-iS5R0Rken5GiDXHvakyn-9y35atKzs
X-Proofpoint-GUID: I-iS5R0Rken5GiDXHvakyn-9y35atKzs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX/m1Zf2xGbwbe
 MI6PFzWa6rELolh8oNpRyPMAmfSuB6rzMLQoB3EzqMAtLM9mA9LVed1yQ0quYppf9jFOTAna/Y3
 GTMla6U2q7PMhHt19uIQTs1Pad5hDHVbItGmio4gqTg+2UdX3dEbMIFCt4T+Fcc/JT6UMNEygyu
 jmEgpe6Xv0eJjpr4xtMeHD1yhbQrZw/2P2s9v1/vjU7lKWVXxHLUaVUntrh91uiroLrRhn0FQy5
 wmnt5431lsUBJ9GpkBZX9Ik27oYf60kU/19Gsfl5bFeIR7GF9HRk/CIDLHaM6arGl264PXGdYI/
 DHl2NxwESh6Iua+LszprdX2V2CNyt7AWtg5fBGPgLV/lEjvIhMiFfPrxt8W+Py8+mkEtYJS3Zlm
 uZ0Yurt8tWAVM/6HeBNnDrwXSsKjWfGAvupTG8ximvK8O+NRnsZmeSUsAm/zlVfnjxxqD3WOUe4
 r6WVEfV1zJoQ+pLc6Cw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXz2lYEk2DtNta
 naybC9bnlQnxBsVPc0Ig30RoBvD7pHv1wJQbRgtvw9V1HI9pcM7MOAYq5rF6oJE4ahHUIyBoaZg
 zeMwS8Rmmo3tSo7qntXtIGfNkZ5v+q4=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0ec0a1 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=XAHeFqa5xZcXBYcoSkkA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_044210_681586_903C8799 
X-CRM114-Status: GOOD (  13.92  )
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
> Enable HDMI output on Qualcomm Eliza EVK through the LT9611UXD
> DSI-to-HDMI bridge connected to the DSI0 B2B connector. The bridge is on
> I2C8, with reset and interrupt lines wired to TLMM GPIO16 and GPIO13.
> 
> Add the HDMI connector, fixed 3.3 V display regulator, bridge node and
> DSI0 endpoint wiring needed for the HDMI DSI0 B2B connector path.
> 
> The HDMI DSI0 B2B connector path expects SW3.5 to be off.
> 
> Signed-off-by: Vishnu Saini <vishnu.saini@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad

