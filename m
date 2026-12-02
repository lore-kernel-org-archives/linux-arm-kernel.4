Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 085B7606A32F
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 21:32:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dwuczpgk;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fG6kb+AJ;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=A4QIebSu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QbjZbcqEbc5CAZAAz7Q1PaUC++dgUWWicd2F6Tq9RDk=; b=dwuczpgkxy42stAJUM/2uJ6NUW
	sLLbYGn/M8qcyLcsQ3aIpopYC6lbjM0iFpblc/9cR4scyNmcdPorbSMjg7sVjvJ+oUtHpXN5GN5HW
	z+rfzGawCh/o39M+4OHfGiv8RGyDTHfbGvf2hNacAICJrNdf81GSsSzr4yupoIT9izXYJiszQmPeE
	muYJ6xN2zvLXdloIWlpPtKGppuzI3l029jMxbpPmjMNi+pHw7jh4E1QcL+KTdVttWf8RUlw+CMphC
	956SFPVQXNsgva1e22r/Y1oJtzbpdCOx+pRhdX3hg8LMfxQsFEYFasobi6SyZSQQjZTWrzd8xbQZx
	Ds/jG+0g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYrvb-0000000Cpsv-2bZ8;
	Wed, 02 Dec 2026 21:31:51 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYrvZ-0000000CpsZ-0FQ6
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 21:31:50 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2LGpOO1316205
	for <linux-arm-kernel@lists.infradead.org>; Wed, 2 Dec 2026 21:31:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=QbjZbcqEbc5CAZAAz7Q1PaUC
	++dgUWWicd2F6Tq9RDk=; b=fG6kb+AJ5a3wRGRxDFFm/yPb1duSA/Z3QV5f5NEX
	/wOIB//riJmnw4VXbKMg1Kh7sY2D7ubBsEj2KM1ejV1HRIU/1+uh5UD2VYdfu5iL
	mMIpW62vReB/T+LSGK/Of4+FZh+01wh9Ovggx3C7kD6O9+5qZhSH4BTuDwrJOwdu
	OBERrtGrOEsfKGfyyRzBr/3zGFH5mPbt+YMJqd1O6uW1FRtfWKPTuRlL0BnWxvOU
	oxOzHk4Mx0E5o3Sxbk2SX7e0B7YVSwLBj3Lu4HQ3zQwkRKJGYOyI5OX3IUcuAIJj
	RFpAcVnbvAHF/YFpvzfQxdxWXF046lhDuWQVD8u3jKd95Q==
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a2bwu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 21:31:48 +0000 (GMT)
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b587df8d13so127929c88.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 13:31:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796247107; x=1796851907; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=QbjZbcqEbc5CAZAAz7Q1PaUC++dgUWWicd2F6Tq9RDk=;
        b=A4QIebSuKpfKiU9RUdJjP4rSjloS1JY+4INf1nuuZseDyxIPpSFd5S6OHS5M1tKi9d
         9sJzjtRvAbPyqx9gTHqpNA+zQ6obfKg16yAgkzuf74VWW68LxoiyQmXRasHGyn/2G02B
         q7qHhYkaOuaMj/uu0oB1uzjcvgNYqB8Sdlms7ziOh0Fj/oEpX/sLEa5NjRXt8mK5z93K
         Ji4uwwZVg8uxShsRnP/H5mmbgLcYgZL7EANCTzXUxkrMzd6HFDBrGln0X1WScxkjVeU6
         XMAqM7IUrupBCCCSL7B7ve0tL2uQAOPhg4e8cZdtBOT4JreUfXhbejy/K+ZphNgkPLox
         KPcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247107; x=1796851907;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QbjZbcqEbc5CAZAAz7Q1PaUC++dgUWWicd2F6Tq9RDk=;
        b=ulwr9tsvVojEUEn/i85qkLxonTPb5GEW+3cjtlrgEdSCkdUY6aNdwHpK64RIH3DKxe
         QSrcoLAwLyYRWRxmSBmLbZ91kpInmR99UsHXkqv5bt2ZZH/X7QjAx+X+TNjKQe83/Brr
         j7QwcFH6doBiDw2BHG1omgj3pu5+Ihhm168/WD+JFZMrrwll2C/pCTjZubrWH59H5MvS
         +rB2wcyMuzVIdBQbW1KGTnLZQD5bqOBxZ8cD5TPnbAFBn56HWsCT9pm1KCdH49CXq1ao
         up55BiGGOR1QTS2nBG3RJHeEtf0QA5okvfeLR+Mq3er0CF7G4ML/f8JjklyuGHAwfmgl
         mcOA==
X-Gm-Message-State: APuU4Z9+rBCvkw+qbuNt6MVThE8QBv5N+pkb94urCHoriBvU0uB69UvU
	BxGOaVv+qxxTL47mlmKW25rQKRo7f/rGGBE9Zve3m4YpUC0dMXvILbljxFoqCDVZl9KYXk6n45U
	CPaYR5L3sCSvw8uucbKIXjRuCud0WuN6tR9j7zSXMgjrEsh0sVdIJO5/XMa+98maO5JungaNXJY
	AoCQ==
X-Gm-Gg: AZFdTZdgmWMYDbe2R8hxWGqIPR0/UHBTiNmEaJIjtLTa/N6dbnKt9db19I1WskxLQx0
	ptiAySiMAbKaoXV8HWjnSnlDMQMNB9aisSGctCR0lOGYhxRhvQ3aJgvObzQiE16czuMw2dAgOOJ
	ZO9wBYNY/BLSSeqc5cBpX3OwWcCMnna8OLqTErTLOmuMDt1TDDdRoGaqR6+aS6+NY0bpm1sw/YO
	RVIANKB6y6UFG2N6S4lmuac5KeUZ5mjLqFnbfYJRkLNLAdRFTSFrqw0l+me2RbYXq7r0LEz7TlJ
	0m9Lo6y0V6cpGXw/7Wl1CDDMLKCa9QkYJh3YrdgqB6yFNzEMDe5LHZymJnV8syvmW/A0Ru5+a0J
	5fnVHj6OWExGgKKVnjz9KHLgA9k3k8M+B0CDmSM1p1ccmAEY3nC0whifz7G7/HyDtMjy3aE2+Ef
	wh5jdfCxiPkr9zHeyQSmKe
X-Received: by 2002:a05:701a:cca2:20b0:1a9:4d51:8c33 with SMTP id a92af1059eb24-1b5cecd3599mr64610c88.18.1796247107141;
        Wed, 02 Dec 2026 13:31:47 -0800 (PST)
X-Received: by 2002:a05:701a:cca2:20b0:1a9:4d51:8c33 with SMTP id a92af1059eb24-1b5cecd3599mr64579c88.18.1796247106428;
        Wed, 02 Dec 2026 13:31:46 -0800 (PST)
Received: from hu-ashoraj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm156904235c88.9.2026.12.02.13.31.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:31:45 -0800 (PST)
Date: Wed, 2 Dec 2026 13:31:43 -0800
From: Ashok Raj <ashok.raj@oss.qualcomm.com>
To: Vladimir Murzin <vladimir.murzin@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, catalin.marinas@arm.com,
        will@kernel.org, mark.rutland@arm.com, lpieralisi@kernel.org,
        ruanjinjie@huawei.com, liaochang1@huawei.com, maz@kernel.org,
        kas@kernel.org, Ashok Raj <ashok.raj@oss.qualcomm.com>
Subject: Re: [PATCH v3 14/44] arm64: replace local_daif helpers
Message-ID: <axCOP3OxlHkylRcI@hu-ashoraj-lv.qualcomm.com>
References: <20261130155506.118408-1-vladimir.murzin@arm.com>
 <20261130155506.118408-15-vladimir.murzin@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261130155506.118408-15-vladimir.murzin@arm.com>
X-Proofpoint-ORIG-GUID: u5QBGP72Bg-bJshHbZJICQqxAqUUegjV
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b108e44 cx=c_pps
 a=kVLUcbK0zfr7ocalXnG1qA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=CzymApcAn8IoBIWkgh0A:9 a=QEXdDO2ut3YA:10 a=vr4QvYf-bLy2KjpDp97w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4NSBTYWx0ZWRfX69pGJkVYOeFR
 puFny5gJo8cVbthJVw7lLcOdzka+GX8IEKOLJMaZflPWKn1RY4+xigFCXuR8nlqA2CcJzS7Cjiz
 aqxl1tG07zePn/zu7oRvBxLxE84JPReah26mARLzO3O7Mvg6HVDY0vlrhVEPokDgBXJlAHr9eLQ
 04SmepZ8if1lEx3rNL7wFCaHp0QQH0P4skXbdBjcAYylk+rq5dqesjkY+8fNqnAqA23SAcbjfWB
 uXRziUoGJENlbJgpvylbsgV0EauPf2qM6eN0TFwG6BsoyCI1XwnoGMJAtHZw057UbhzrbxK6Arz
 SiozhL97qn8FLVkkkOjnfGoS3eJXHeThLXwT1zTrrk80y22bYLmQguutUE0iNhxT5a62FOL9s0P
 6hSjT89ArLvL/EOePkPMtWLYmHDH2Bh8SmomgOCR8X+A6EKKJHOz6XzrckHzPeYwO6xLIEumvXa
 CAen7IflasvepCLy9mA==
X-Proofpoint-GUID: u5QBGP72Bg-bJshHbZJICQqxAqUUegjV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4NSBTYWx0ZWRfX8DLoStqA7VNG
 FeJRncEWMMcH8ydWqnSHm+KYev9N7v2G67AGxo1twe7UgfDDYjmRNx2Rk8hHKXftPa91Kk4oOfg
 Zd7UDJCpe0S7sobhCx+lSThRwc3CBHI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020085
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_133149_119496_21943DDE 
X-CRM114-Status: GOOD (  14.87  )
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>  int __kvm_vcpu_run(struct kvm_vcpu *vcpu)
>  {
> +	arm64_exc_hwstates_t hwstate;
>  	int ret;
>  
> -	local_daif_mask();
> +	hwstate = local_exceptions_save_mask(CRITICAL_CONTEXT);
>  
>  	/*
>  	 * Having IRQs masked via PMR when entering the guest means the GIC
> @@ -683,18 +685,18 @@ int __kvm_vcpu_run(struct kvm_vcpu *vcpu)
>  	 * only way to get out will be via guest exceptions.
>  	 * Naturally, we want to avoid this.
>  	 *
> -	 * local_daif_mask() already sets GIC_PRIO_PSR_I_SET, we just need a
> -	 * dsb to ensure the redistributor is forwards EL2 IRQs to the CPU.
> +	 * local_exceptions_save_mask(), via helpers, sets
> +	 * GIC_PRIO_IRQON along with pmr_sync(), so we can be sure
> +	 * that redistributor forwards EL2 IRQs to the CPU.
>  	 */
> -	pmr_sync();

The comment seems to imply that the helper always sets PMR is IRQON, rather
than implying that it always writes PMR and executes pmr_sync()?

The comment seems to imply the helper is always setting PMR is IRQON
But local_exceptions_save_mask() seems to pass force=false when the current PMR
already matches the target; __arm64_update_exc_hwstate() and skips
the PMR write and pmr_sync(). ?

Cheers,
Ashok

