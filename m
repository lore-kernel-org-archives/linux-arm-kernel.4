Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3291606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 23:13:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RkClZjGs;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lCcZxcLG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WI8LWO25
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hob2bIXnwOS2VcgR8sgCe8wpTYskY9vhEvQkOV6tBPg=; b=RkClZjGsbPmfy9QaJs2WHt65U7
	Ocmsx6HYK5h8UtCW7T+jbbDomgUsGR9qtVn+OmNvjogThNwXDCfhUvYOsasM86l7QCrA1P/AInpEP
	Z6QJBQW1L86SOf2UXYgGyreQi9VeBr9JYL4NZMgWYCrKJ6jtG1bvNKnfGwUd7g+4Cj2RsV2B3lqzQ
	HlKT7XSdS6TPSJP/rAOt0eobzqvtS2ubux8PIPjLMImbEKHin204Wo8emqU1C6hlU7Zcd3hdsVZuI
	Hahb3TaXA2J3U1PXxzGmRwQrPMwsQnk/hwH2rCrVkMIDLO9S38dZQXk5IIhdi6viVpLQccdnxQJlN
	Tk59eu0w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtVv-0000000Cyhx-2XYe;
	Wed, 02 Dec 2026 23:13:27 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYtVs-0000000Cyhc-3hxs
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 23:13:26 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2LGtS61854414
	for <linux-arm-kernel@lists.infradead.org>; Wed, 2 Dec 2026 23:13:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=hob2bIXnwOS2VcgR8sgCe8wp
	TYskY9vhEvQkOV6tBPg=; b=lCcZxcLGkE9hV9N/dM6Ds3G+QjyYx/lZvNjPtxf9
	++gAZqCfp7wSDIZjqMlJPAIXy6ilYkADzvb8TEJbHgKNFXje34BcWqcJjDJ+m/Rg
	/Shpl2Q+kOR+ntSSr/a4Wziy1A4k+Pmi2ySTn6KLxBYyqgWWStVOOelKx2rUcvlz
	E1GcGwy/5dDE05S4GdRnd/DCxqeH6wBruJOSbSrL57kSv3QAjdSofTeFu44GS9pX
	EXcoPXNI39aJv7D3Rmn5/OzLNoyRo14TMS6AO+gwr5/pBJ6vyC3x0v6Jn8zdYi5J
	C303a5QmEqgWrO/cODuwTQLFZ8Gzvt62iKmy1n9yx0t6Ng==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahwjtv5e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 23:13:24 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b592e9841bso15112774c88.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 15:13:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796253203; x=1796858003; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hob2bIXnwOS2VcgR8sgCe8wpTYskY9vhEvQkOV6tBPg=;
        b=WI8LWO25X39HnR7nvwGvD0xc/xFcAK72eUlf+bLzhzxsoRkkiN9eHjJq8t+3QoSzBT
         2E5z6X2WiMXO8Rr0pnqzBef5jr8pJH7JT3/85mwBgfzS4GqXLb9/R/Bt+DhnVQ0ObbWS
         HmZyvBZLsf7wq/kaP66kPo8I0laq5bq+eKmIgGKu2gIi4hc54EnSJVwRc88t2VdiySvZ
         sH+isUmc/gdn1vNdjJy37+x66bq7emoSXrLUQT99e4sFwJ7twzvtaZEV5Ytvcmn+MBwW
         IT4hvewNhcdA2PRdNEgigygKuE9TZzGdW47ImXdtqjwasyKShbi2Rndz0N+9XZvKOzY0
         V8yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796253203; x=1796858003;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hob2bIXnwOS2VcgR8sgCe8wpTYskY9vhEvQkOV6tBPg=;
        b=elH8Rc8GfUTGhaygGFuDehGZpvUMJMTyrBglSi/RQ3PJX2U7G3HPLpqE9+x2hHXjtl
         gY3Em6wVvIG3dvNzFprX0ljXzeE419JSrPARjB3V+wVPDe5BUpVGnRNHqtLCaBkav8tm
         fK986i3endQ76VPyS3d2/on4OCL0FwvDhqvB3heC+nCn8Jl2VGJ6KKu0rnGjtEF8fLzs
         /bfmzzhmrNmb2vgkSZ09pTdSt1u6tQ219tLeSQVMef49yYIpZfuRr2qA8zqJ4JZdnMqu
         C0iOrwIHfJ/cr2uLGw/dcHN62O2lKU6pJx75eSCqQr2HFl4seKI0KVeLy1ekReBB/7JF
         aFPQ==
X-Gm-Message-State: APuU4Z8JJRSY0PNbufDjZMzqeLuCGgdHvTboV55fR7u1v06peO3h+jHM
	3oDdHeompjpparAu3XTBfKtrHu1ZaiPOfg5WnhmqR3oFJewJBifTQ07lJ0ej42MN9Bp8JdTQcv4
	tH2FYG6Qu+VtN13Z4p4kxhOatBx9JCgxxONU/koc3q7wkozQKkP+qNAIxCLg/Iv4zQGl2M0MHgQ
	+ONw==
X-Gm-Gg: AZFdTZc4Qzf85u5TuZ4eGuRXEXjdRPaOiN3e9V1w5qKdFhkwFuxGXq4HplpPHzFaplV
	ZSLm8QdctdUwe7dq2pvZ8x4wmtHTcKLTroKvOI2FjyF7z1HBZde11/DAKj+49IHiLu+cNUSUCsn
	2TC1a8udfxfo30MoTCkk3qxqhXMX8v7Do6ARxMMvpj8mZ8tg4cnmUsH/Yg3mTaElezA1NmAYbHn
	vYSIVN5ZclLjdf7SPODwgZTyMURsB+JU4ITm9gjet51qfVyp2lUJFNAYbCiNj+rYphXBxWwHdr2
	+/iZpz3RoCUrjQlyRftBfvzmyde7pBixSJ9FYa5SBCx4C9A4JoUXrkKDPmboy8DjYwZYbQqCTnI
	idMTSkixJv847MIp3uQR0KnxkSP/5xntx/LPsepCQQ1iY5Ezepm2xe7CTGFhVvlDlhavvw54YS5
	Sh5SFgrB0pKu4waVAP3iBo
X-Received: by 2002:a05:7300:6018:b0:381:9593:9984 with SMTP id 5a478bee46e88-3857151d6abmr38493443eec.37.1796253203231;
        Wed, 02 Dec 2026 15:13:23 -0800 (PST)
X-Received: by 2002:a05:7300:6018:b0:381:9593:9984 with SMTP id 5a478bee46e88-3857151d6abmr38493433eec.37.1796253202698;
        Wed, 02 Dec 2026 15:13:22 -0800 (PST)
Received: from hu-ashoraj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e96bdsm114040022eec.7.2026.12.02.15.13.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 15:13:22 -0800 (PST)
Date: Wed, 2 Dec 2026 15:13:19 -0800
From: Ashok Raj <ashok.raj@oss.qualcomm.com>
To: Vladimir Murzin <vladimir.murzin@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, catalin.marinas@arm.com,
        will@kernel.org, mark.rutland@arm.com, lpieralisi@kernel.org,
        ruanjinjie@huawei.com, liaochang1@huawei.com, maz@kernel.org,
        kas@kernel.org, Ashok Raj <ashok.raj@oss.qualcomm.com>
Subject: Re: [PATCH v3 31/44] arm64: nmi: Add handling of superpriority
 interrupts as NMIs
Message-ID: <axCmD3b9a8hVMeEw@hu-ashoraj-lv.qualcomm.com>
References: <20261130155506.118408-1-vladimir.murzin@arm.com>
 <20261130155506.118408-32-vladimir.murzin@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261130155506.118408-32-vladimir.murzin@arm.com>
X-Proofpoint-ORIG-GUID: L1Bul8SlQreKVofVpI6uPaK-iQ7_58nk
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA5MiBTYWx0ZWRfX5+9JqLrU/QCY
 TkoQan3McebMmOyRW0sD9RHKUSNvXSlUzRNQ3JHKZgoJ10do5C/jtgnymI2l0F3mlWlGshV9mlU
 rtfp2QuFjI4ioYGP1CWlPSNQByiIccc=
X-Proofpoint-GUID: L1Bul8SlQreKVofVpI6uPaK-iQ7_58nk
X-Authority-Analysis: v=2.4 cv=JLuuIMKb c=1 sm=1 tr=0 ts=6b10a614 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=838j18LE0sWVFKvwil4A:9 a=QEXdDO2ut3YA:10 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA5MiBTYWx0ZWRfX9ox7zXH6TQIM
 a9OZqSd4zbNqat7pGRFCnNKCWj2tRLyavW/bKDM6NzB9taO5Mbc+UO3rm/rMA3frvcbmKpBFcae
 5t3CErIsV84GAltDSaS/1TqEEme3YzzizmJ5Yja3lD+r+yNFIZ6qxitM96EaiovPygSqYohnB9E
 1C7MbvDyvkJfxAfZtbYRz9mDVMlJQgJYnFUu04+O9rGyuukGaT6bOtAFGkr8C9YQ2zJG70KAS3G
 B9fukaVogEAGOJAT3GUPqqdLN5bM1KM/TBP/7ARqGbnUpI9Fp4Is7mMCMGfUh4VvFZE9mAMc4En
 6TCWt0kpSRNJGMgUmhfov3wTrOImKGIqTKz0Kcz+VXjYr8O0mq76IKQD5+9cpq90N0URAM2xyA4
 8GFJw9YCWtgbwvNrr8f1/dJaqkDxued3qWclvs0J6s2jlaJR/yjMH8Hi8JiWxLuN2lEByINybW2
 YbfNGnJYhoVN+CULoIg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 priorityscore=1501 suspectscore=0 malwarescore=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 phishscore=0 clxscore=1015
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020092
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_151324_968741_11794973 
X-CRM114-Status: GOOD (  11.45  )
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> +static __always_inline void __el0_irq(struct pt_regs *regs,
> +				      void (*handler)(struct pt_regs *))
> +{
> +	arm64_enter_from_user_mode(regs);
> +	/*
> +	 * For the same reason as in el1_irq() keep NONMI
> +	 * context for pesudo-NMI, and switch to NOIRQ

not: typo in comment s/pesudo/pseudo


