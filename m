Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6582606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 17:46:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DPjNMPBh;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MznViqtW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Cvza+WRd
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8uRvfWmyMnJ5WrEMeUHSWPfkBJ5yLhmTbXKpOaASNuM=; b=DPjNMPBhO5wlW/wvx3deUC5jrI
	EZ0dTNSBqf+DcjsrhlV3V8V4cVY4hblhbKUbkb8fyvLqcsSQHng+HaRFPiVG77JzG3G/2dX7zDINI
	TU9OCVaU73ONqIynHrMyEWZPQJc9bMVWfAix2IlVt2ulg3ML8geGLBIUg4dA2gHBaxZ5mifInM1bR
	V9V65etvwexQE7I9ZgWurkF4A49Z3FKXRFnpl4zDT7mDOpAVfxXIhiwaTaa9bwSDzl86Rj9X9gaPs
	O7sbcwqOULX//zmRN3EDep6dkF1/FHs8uTXq+w/apYuJ0/w/L1LqzXTIr0ZCgmYjQLh2tqB8xC2d+
	EJA5CaTA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacmf-00000006kWS-0wuq;
	Mon, 07 Dec 2026 17:45:57 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacmc-00000006kVL-1lf8
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 17:45:52 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GV7iZ3215866
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 17:45:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=8uRvfWmyMnJ5WrEMeUHSWPfk
	BJ5yLhmTbXKpOaASNuM=; b=MznViqtWhIsH5U/+i6ukbKp18pE1oJUJAjFqqgpA
	sYzVP8xRgKQLhjML2vbPc/jK1FOplcikvhenZZUT0Zw/ST3Gfy3Tm5cxnLqGrB93
	0G+PMii2GL7rc18hJLJTUeC3DNO9QsS6kxX9VJOpM4CoHIDFVmGYZrW3pcZEQ0pH
	hmPEeoayJRMJVOTk2Obp0Cy3jKrZg8HLET6LogLXX1RYp+qQ58cxIrhCUf13vXG5
	UNNlxqootf1Cbs0Lh6DM2l0lmCN9ZrA7cuCAjIy0qtXWXznnbaTEux4vSMCd7n/W
	9XGw6nFrcc/T3iU5bAJXRnjmprG6JSVDESVFsiNxh2iDNA==
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0u64v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 17:45:49 +0000 (GMT)
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-86287b38a31so4574523a34.3
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 09:45:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796665549; x=1797270349; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8uRvfWmyMnJ5WrEMeUHSWPfkBJ5yLhmTbXKpOaASNuM=;
        b=Cvza+WRdcxlBCDjABFSE/7gIY/swdMwEkvuKXRQJJGFnaagfRGgJFB1U7+qGxntZVh
         z09x1Ydc+yDEq9iuVSRiXxLVgRPd02gXkyU6jhNSyutjoeqOwUJ0O+JhIZrfwBJkplUx
         7ZR1+w6rVnBh77OuhMdqs/gxLxK7THOJ/lj7sE9D37LSKjuGGUxt7cfNDioNI8dkrDiM
         7tugjVrgHlcc5sZVjHvJVVbxDNqjqS7VKa6Vi8bH65OXI9WALnUBHAlA/+1WiED/5dQI
         bUfBnRispZydjfUlSdrdwYb1oRIEqe2FxYBgo4njfeorFgchmPmDPTP0T+pV9D7adGIl
         xMEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665549; x=1797270349;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8uRvfWmyMnJ5WrEMeUHSWPfkBJ5yLhmTbXKpOaASNuM=;
        b=cMqVbhN9x6EWmznpWTf9VYFCJOWyzc3EXIB9AQiEI9iMfQ2+lrJ0PAt/K9OgDspMGw
         mVSmXe8A2nsyTZ2RZz0slcKNtInFpGrqqGXSDaFjmdt4PntlSDzQFPdNBtSQ5vuk1dhX
         Mqy2c8Z9hP99ynTo6UZKvlwjyuBTT7zlOtmKxXYnCSoWf80W2KnXgQhuxaPwiotSAR+9
         NjmxqaSzB0YKPYYbfMwo2vWjgf8gKKusAsE0dZpqSOCjMpKXjOqJSt+pQJ7vqp8v9k6R
         YGT5X5Spj6NVpKoX+keYlWRAv8FEoS1C/S4JF+5twCddWlDw5ANDKg5b5ZW4q7kXRMKh
         lBIg==
X-Gm-Message-State: APuU4Z8KnuGn6NfiMQ9uWprp3F8fMJ/YNkJ/oj/QvGdZA8jTpCeAEEcb
	UURR29cvgXR1vB1Q0Qd6N+lPbAKRVKuKQ+XMTyoTCvhLN/kHY6mCnXZ0Usp4jhiEKRCg2ZS18dF
	4HVfLPcspJB1RKszTdCpg6798ZJ5NFtrhKkAYHP405JJjHIL+DzB7OhSUK4ls+7GJ+O4nWpm1KP
	DR6w==
X-Gm-Gg: AZFdTZc6NHfJKdfKhaZqv3vs/xa0L5/VCCwlpS2TicUO0oZtt4CW7SJb2dirgiM4YuL
	eODIyqxIseDHneFAu/iqG/b4o4Ww6j2II1KT7sOxDf03vZOmxJG8P698NuvLBCONSaBAvUnC65i
	tEd7xbk9Jx4syrrGGo5nmy86gzghXLjDqTGikO8S4cm1E60q4f28PFjc7SVl66UsGWQnc7e5jYF
	UxyN51KWVekUYGPEhbhFeakz3CLo4oCAGFhJC5VIJVPyMH4wysYb3/7/ieM+8Ow4jf/IBczJag/
	Ou+Gea5L0wN/p5LcmvshGU6Hh8e+DaqpWaTXUuQiR9p341RakVOmBDjZj4mA7W0LRNep674ZJP9
	DumID48/QL9Vzt0n/Vm4BmuKTvc4mcOFD6IC93bjrEAr5lukg8VrBiJ9bM9FGyTkvfTGrmp98Ac
	oyOkQUt6TJquPrwtoEOe3TYQ==
X-Received: by 2002:a05:6830:270b:b0:862:7ba1:9b35 with SMTP id 46e09a7af769-863f89a46abmr11545253a34.11.1796665549193;
        Mon, 07 Dec 2026 09:45:49 -0800 (PST)
X-Received: by 2002:a05:6830:270b:b0:862:7ba1:9b35 with SMTP id 46e09a7af769-863f89a46abmr11545225a34.11.1796665548762;
        Mon, 07 Dec 2026 09:45:48 -0800 (PST)
Received: from hu-ashoraj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f81e7629sm12148613a34.6.2026.12.07.09.45.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:45:48 -0800 (PST)
Date: Mon, 7 Dec 2026 09:45:45 -0800
From: Ashok Raj <ashok.raj@oss.qualcomm.com>
To: Vladimir Murzin <vladimir.murzin@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, catalin.marinas@arm.com,
        will@kernel.org, mark.rutland@arm.com, lpieralisi@kernel.org,
        ruanjinjie@huawei.com, liaochang1@huawei.com, maz@kernel.org,
        kas@kernel.org, Ashok Raj <ashok.raj@oss.qualcomm.com>
Subject: Re: [PATCH v3 29/44] arm64: nmi: Manage masking for superpriority
 interrupts
Message-ID: <axbwyUqlkvZ4HomH@hu-ashoraj-lv.qualcomm.com>
References: <20261130155506.118408-1-vladimir.murzin@arm.com>
 <20261130155506.118408-30-vladimir.murzin@arm.com>
 <axCPxaId5F1OgFvH@hu-ashoraj-lv.qualcomm.com>
 <70c5166a-f768-4279-b744-a34a9210bdc7@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <70c5166a-f768-4279-b744-a34a9210bdc7@arm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MCBTYWx0ZWRfX7V6pGqka6ZZg
 vAq5bBFPNVr7ISKXhr58qBY0pFGmZjnFSFYVKFRqwzSfLHt/XWe41wSEi2ZP5aLXnFJM7+dx33H
 DBx9Jqv/nOGvfj6tlqVn3Mu25oEiqHdkOsrj1QoH+OZ3kV9BjpWwiLyzzknMoZ27GLQ3MEZzMtj
 DkdbQalPPjYfyMpUBrVuQ8yxCjALpxf+BrbfhP0Iwgyx8BzDYr/Du7l3jejM9tdz8EcdIFDI3TL
 e/7yTwLW3qH7vRcu+dgEhKmms6LrTgiQlRK3cSJqbp5Bwi5n0qBmBhifrGYQLSduA1mTik4cn5t
 l4pp55p43FqVTpNvMRxSEPdZAummVJCbuiav7Ikn/ATHi+tIom6ADgf/nmHZWDBUWTw7hWfbSdk
 zuqqNyGp+CZk5Lk3aBwB0eD+wf7pvPvuVkY5yJIfeXC4OFyuNDaAOkY5rHYQdumVLERt5z8I98A
 /CqOJQMeM5Vk9VzpDfg==
X-Proofpoint-ORIG-GUID: QiObaGBGqr1gCtPUVG1EosKv9vJIvdpj
X-Proofpoint-GUID: QiObaGBGqr1gCtPUVG1EosKv9vJIvdpj
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b16f0ce cx=c_pps
 a=+3WqYijBVYhDct2f5Fivkw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=kRZJ9MgnAEHWBAhX9MYA:9 a=QEXdDO2ut3YA:10 a=eYe2g0i6gJ5uXG_o6N4q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MCBTYWx0ZWRfX7KLf3M6u3BxA
 RvHBhsJopjVNylPqUkQtvRgpyUkpktZ4Ml+aY9cS7QqEj1U2R1QRrzKgfIbzYtNk8F4QmfFRaf/
 /zocqvhn+61ATR5QGq2wCCQKwR+HwxU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070060
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_094551_140066_4FCDA67D 
X-CRM114-Status: GOOD (  15.24  )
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 02:18:49PM +0000, Vladimir Murzin wrote:
> On 12/2/26 21:38, Ashok Raj wrote:
> >> diff --git a/arch/arm64/include/asm/interrupts/common_flags.h b/arch/arm64/include/asm/interrupts/common_flags.h
> >> index a4e53c51dfe8..1055cfc8a2c4 100644
> >> --- a/arch/arm64/include/asm/interrupts/common_flags.h
> >> +++ b/arch/arm64/include/asm/interrupts/common_flags.h
> >> @@ -20,6 +20,14 @@
> >>  /*
> >>   * Exception context mapping
> >>   *
> >> + * FEAT_NMI
> >> + *
> >> + * CRITICAL -> DAIF + AllInt (corresponds to the state on exception entry)
> >> + * ERROR    ->  AIF + AllInt
> >> + * NONMI    ->   IF + AllInt
> >> + * NOIRQ    ->   IF
> >> + * PROCESS  ->    0
> >> + *
> >>   * pseudo-NMI
> >>   *
> >>   * CRITICAL -> DAIF + IRQON  (corresponds to the state on exception entry)
> >> @@ -84,6 +92,9 @@ arm64_exc_hwstate_t __arm64_exc_hwstate_of_nonmi_context(void)
> >>  	if (system_uses_irq_prio_masking())
> >>  		return (arm64_exc_hwstate_t){.daif=DAIF_PROCCTX_NOIRQ, .pmr=GIC_PRIO_IRQON};
> >>  
> >> +	if (system_uses_nmi())
> >> +               return (arm64_exc_hwstate_t){.daif=DAIF_PROCCTX_NOIRQ, .allint=ALLINT_ALLINT};
> >> +
> > nit: Maybe use tabs vs whitespace like the rest of the code?
> > 
> 
> Bah! Thanks for spotting! Fixed locally.

:-)

Thanks!

