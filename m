Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4867B606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 17:44:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=AH4rdi+W;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=i7P4YIY9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XJxTZuTU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OZCpcS6uNXKfKzUFWwC/tCPsLFyQS2FhPtpyYR56JFQ=; b=AH4rdi+WJnoySzg1ZpEitNdogB
	FIZLI8VPc3KRSl1t0o+UgLr2Q+9kEAuD3eLb+YPeuQ96kYqhy/CFxDux1ccZJclyvEUOrNxEz0czx
	E5/p7SgNu5fURi3R8OQq5jE0fLKEo56NxXOV9E39Q2E8V8qmohmDoZfeaZCaAw3+7dMeEQ2lMC0bJ
	Tjy05Ob4JziWNT9yGGTLSwshBJpRiCp4Ltpuw+tLYufl+pV2CpGv19jyT0HnaJKEHuAOFlmJWbI3z
	LSV3zcMNf2Mt+GvXCtptH1BHw7Yt3gL9QQdIP0OBhz1jQIV/Qe2Cc8Z3RfCtLqvNUS7QHgpo0zGnY
	GZ0aOTkA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xackm-00000006k8J-24ZU;
	Mon, 07 Dec 2026 17:43:56 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xackk-00000006k6t-1a4N
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 17:43:55 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GV4SK4165626
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 17:43:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=OZCpcS6uNXKfKzUFWwC/tCPs
	LFyQS2FhPtpyYR56JFQ=; b=i7P4YIY9KZ+vh7RDVyyKQ6VwASAapE1lulKW8Vqg
	ciRbe0iDJNI5rBoSinydaiSNV1oCCO+KU4PZWPVnUsNCSObL5lD3YZWdH5wg26X3
	AcGAN8VOCu+DSI/+NdI3o46ciMKosHXD/8MGxraFc4LBt6VKoFcODB8Q+GMw2ChY
	cR4sj80CFua8rA9gT6NtM+EFO06aJnQCjPs4WU9WuIdY3qLG0mBxMPzqr75mjjLV
	0yYu8m0OXrFzN3WDjZgPiOMp5Fz34fV14RLIw9lxO9vHgiH92N5+eGjJVHEwPiNf
	w7eLqKpM7kGMeyiuVZGkRmSkdRkb+MbIWb2d0j4xhFjDeQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw0e9cfh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 17:43:53 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so46615325ad.0
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 09:43:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796665432; x=1797270232; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OZCpcS6uNXKfKzUFWwC/tCPsLFyQS2FhPtpyYR56JFQ=;
        b=XJxTZuTUQvq81lj0SK8hLgut7YeTTDYfG4Qo91LXdcHDgNDpUuuD3CLrMdh9RZvCrr
         ShMpSe+PrTFDKoxxiCdzSIE/+nquNTBM9M8lRHNRDBFBE7TavRVMXUSdiIj8vv73mh6S
         nvvtnZex2WPB8yEI1Tm0mRdqu1zQOss1dZvQyXTQqx81qcd9IubPp0z3J+WxRF2b1OCX
         Vq9EVbmxwACw1w7XhlocDgGghpXoc+ldZJhMbaIsHho1ejXuF0n5oE1+f18qDW2fExKj
         mb+Sbc2IP9Hr8lAaIKAzSD1Md/b7NjyWOkkd1rKsrYRLe1d3wHntfVq7y4ZPwLrtPPM8
         XgGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665432; x=1797270232;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OZCpcS6uNXKfKzUFWwC/tCPsLFyQS2FhPtpyYR56JFQ=;
        b=W9/1QXkdOfYWbIbUm0ABpdeHpbAz0bMThEBkPv+yJhwmbUgHn2kRtO/pcEOVkZQKed
         xsBAql5yne/c3CSdB/IZRjklXNPm+IXta+YWdFyEiKcrphJYBlOz+pha1ItUNl56hlsx
         ifz7wiooCxbQ54C0pwByrzibaW1pTF8YIX4QQ/LCplTHnpmwLAFB9Sb1/t3u1vJrdjZJ
         2HUFUwKcj2hHHVgxlmtuHdvdOEiqS6mGdoeVetBCDQAdPM/P9TZObW6q/5KnavHJ+QuB
         SRlWR0m/7mD7JiAz4CLjlQGnlaidACZan8spsS1xsGtEbRXj79JceCDNvRxr2m6/JTh9
         qNvg==
X-Gm-Message-State: AB4q+uGu00xQeoRLXW4Tsgv/FVcGo9+4ZGOKyq9MLZ4CYRXOzuORBlqE
	8AvIof8WkegQKUDi50CtsCw057erJIYaQLXcp0YxSxivpw2PMc5D1xE6lJGSkaH84HbrC82bDLe
	3A64qUQzrWFEKB14kle3s+LQfaJefjM11fJDRmmKPWi4WP5cqAQauOAzfrMLZFmLQQlS9paYVw4
	A8OQ==
X-Gm-Gg: AZFdTZdsIVF3W2xJ4JCczl39ZN5Rk5Ae/cOkeIABVdlg0ozABf089967faHfM+89wgQ
	dT0KQeQw8UjtMXT+5oQtI155kalaqgLUgXEcFiRY5CNS5IYBRv8e1fRCxIUnFHR8/U8dJl8fA9x
	HIZ1Qsj/aZR18NGa8DkWFTINX2edRKkSIH/p6gVCBaI2NqHuaG04Om1OfuPc2Uv5uVR9g8GgSBw
	K7tliqSh8HfBzJSudQhZy8AwxuFGT2am/XVV+UXdB6VHaxuagZO03GlX3F2W8a6unxRnJwLqlp1
	Xx+IF62eC1YZC/V/qiJwbDhVjsFawy8fp4SEuXADmMkTZj5++ySojiUtpiTvTVbJuPBLsJCv+sm
	GU2pqAAq4zIkgj1ICcuTfm0OWH+p65rCdP5Hyth6/BuLuzuhPZBmj0XgJsUjrLfyZRGdp9Dq0bc
	4JbpJhPQ9GsQuBAPDQJrHr
X-Received: by 2002:a17:903:4b24:b0:2f0:8799:415f with SMTP id d9443c01a7336-2f1ba1ced32mr108015435ad.44.1796665432496;
        Mon, 07 Dec 2026 09:43:52 -0800 (PST)
X-Received: by 2002:a17:903:4b24:b0:2f0:8799:415f with SMTP id d9443c01a7336-2f1ba1ced32mr108015235ad.44.1796665432072;
        Mon, 07 Dec 2026 09:43:52 -0800 (PST)
Received: from hu-ashoraj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7964777sm53032235ad.67.2026.12.07.09.43.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:43:51 -0800 (PST)
Date: Mon, 7 Dec 2026 09:43:49 -0800
From: Ashok Raj <ashok.raj@oss.qualcomm.com>
To: Vladimir Murzin <vladimir.murzin@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, catalin.marinas@arm.com,
        will@kernel.org, mark.rutland@arm.com, lpieralisi@kernel.org,
        ruanjinjie@huawei.com, liaochang1@huawei.com, maz@kernel.org,
        kas@kernel.org, Ashok Raj <ashok.raj@oss.qualcomm.com>
Subject: Re: [PATCH v3 14/44] arm64: replace local_daif helpers
Message-ID: <axbwVbkYqnro1kYp@hu-ashoraj-lv.qualcomm.com>
References: <20261130155506.118408-1-vladimir.murzin@arm.com>
 <20261130155506.118408-15-vladimir.murzin@arm.com>
 <axCOP3OxlHkylRcI@hu-ashoraj-lv.qualcomm.com>
 <590fd07e-e1c0-4988-9171-83edf2b08e72@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <590fd07e-e1c0-4988-9171-83edf2b08e72@arm.com>
X-Proofpoint-ORIG-GUID: q92qE7pYfL5plxP1dNIkdubNLaf2wbN_
X-Authority-Analysis: v=2.4 cv=GOSdgeNK c=1 sm=1 tr=0 ts=6b16f059 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=y0_zy00ek2EO0iyiiKEA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MCBTYWx0ZWRfXxHBZmAQti4FC
 Z+P3yH9OLpUM49PBNMTt5t3Lq2ndh+wTsmQTpDm4vqt+VKzmPuUmso/5wedWKxNeAiOg298rgRM
 MdOP+6h6ZU+PDRbicLkpWYQmrZTJDPHPP5g4KIANPvWtXMqz8wKpr5RbwRR/Mjy+VMIUegFtiQ9
 tnRh0gZN9PBLfU6wefvhLk+V41EQw2UfrQbp8h42zKVhq+ABw3FK6YvMy1kNzxrZmOrgHatXEu0
 MHjbt+V9w2HPPN7fuULYKjbskvw1t/ADDewHhhZj6RNW1AYdokwOKtzyFVLBdoHr5w9jf/DnIqa
 rlcc31oSDhzkA1dVJ4lyttYJwqzvB2o+/a4B/YeerhKF0I1aDrFw3X7VAwLXKs/whjMu3Ewhj5I
 xCM387rkrAiMAEDkKUB6W8w5lCSaBYfNbwR9j+RnOQtylQqt6OnY3A9ul0rWdw1E+VM3rpqmD0C
 7G9CDdKqngYmdcu7a+A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MCBTYWx0ZWRfX7wk/TZU34yGQ
 bxuA2H8/kcpISw0OvuQHqO43pl09ObVWuWGj4Ac1QCQoa+PwjRbkPHKPKq4woBJBatrg00oKRDI
 +iuLPvuGt1ffXmRwsRnyq7S9J4Th5C8=
X-Proofpoint-GUID: q92qE7pYfL5plxP1dNIkdubNLaf2wbN_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 spamscore=0 clxscore=1015
 lowpriorityscore=0 bulkscore=0 suspectscore=0 adultscore=0 phishscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070060
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_094354_440867_C893E599 
X-CRM114-Status: GOOD (  24.98  )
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

On Thu, Dec 03, 2026 at 03:36:02PM +0000, Vladimir Murzin wrote:
> On 12/2/26 21:31, Ashok Raj wrote:
> >>  int __kvm_vcpu_run(struct kvm_vcpu *vcpu)
> >>  {
> >> +	arm64_exc_hwstates_t hwstate;
> >>  	int ret;
> >>  
> >> -	local_daif_mask();
> >> +	hwstate = local_exceptions_save_mask(CRITICAL_CONTEXT);
> >>  
> >>  	/*
> >>  	 * Having IRQs masked via PMR when entering the guest means the GIC
> >> @@ -683,18 +685,18 @@ int __kvm_vcpu_run(struct kvm_vcpu *vcpu)
> >>  	 * only way to get out will be via guest exceptions.
> >>  	 * Naturally, we want to avoid this.
> >>  	 *
> >> -	 * local_daif_mask() already sets GIC_PRIO_PSR_I_SET, we just need a
> >> -	 * dsb to ensure the redistributor is forwards EL2 IRQs to the CPU.
> >> +	 * local_exceptions_save_mask(), via helpers, sets
> >> +	 * GIC_PRIO_IRQON along with pmr_sync(), so we can be sure
> >> +	 * that redistributor forwards EL2 IRQs to the CPU.
> >>  	 */
> >> -	pmr_sync();
> > The comment seems to imply that the helper always sets PMR is IRQON, rather
> > than implying that it always writes PMR and executes pmr_sync()?
> > 
> > The comment seems to imply the helper is always setting PMR is IRQON
> > But local_exceptions_save_mask() seems to pass force=false when the current PMR
> > already matches the target; __arm64_update_exc_hwstate() and skips
> > the PMR write and pmr_sync(). ?
> > 
> 
> Perhaps whole comment block need to be taking into context:
> 
>  * "Having IRQs masked via PMR" implies PMR state is GIC_PRIO_IRQON
>  * "Naturally, we want to avoid this"
>  * "local_exceptions_save_mask(), via helpers, sets GIC_PRIO_IRQON"
>  * that implies that force flag in local_exceptions_save_mask() is true
>  * To make sure it propagates to distributor we need pmr_sync(), yet...
>  * ... __arm64_update_exc_hwstate() would already do pmr_sync() since PMR
>    is GIC_PRIO_IRQON and force is true
>  * Thus we do not need explicit pmr_sync()
>  * Note that local_daif_mask() even has comment saying that it doesn't do
>    synchronisation, that's the reason old code has to do it explicitly.
> 
> Does is make it clear? Anything I can do to improve comment?

This does make it super clear!.. 

Thanks


