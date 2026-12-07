Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4808A606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 17:48:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ErJpfhrZ;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KJ57TnX9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H0jp2VmN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=K9xZpcS/PzG4q0WeZc2EOWZyOpm22PEi3lAn3A8lyDM=; b=ErJpfhrZg1qacUkUe/MWyCR4Fq
	spP/ntdWRlsAZwtF0drpjRxQWpfqcwEe4is/YdfSY+VYA5txSByvr4UEw/Xp7kKlVSk15a4cp81Hd
	9agwzRXWhr8Cej7CFtpevOzOUJX6NwMKxZ98v9XBAVix1tzLdCZOWZvFS84V5Q3c7Y2lvSLMVF5zW
	SzvEpGvPz3pyfvm+Z2A8JXFORBR2cTpI6+4lyC8W+6LxkZtMK/KICASyFWJVMk2e9NbLB9yQPgsl3
	CP+ekgFVDLe8XyZluCjKqff1vrNcLuxMEE8EhoFsqYv4+X6Ba8OHq1XKvEP5Pl4Gl5cLbd0clYv3w
	NC12PlHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacpE-00000006kl3-2mVA;
	Mon, 07 Dec 2026 17:48:32 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xacpB-00000006kkW-4AWR
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 17:48:31 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GV8QB2338004
	for <linux-arm-kernel@lists.infradead.org>; Mon, 7 Dec 2026 17:48:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=K9xZpcS/PzG4q0WeZc2EOWZy
	Opm22PEi3lAn3A8lyDM=; b=KJ57TnX9bTIm9pEuwXGZFpGawJgWNlj0suewxcsh
	S0VSiRpy2m5ggItcsefTNGD0gLcVEEV4G21xNlwnFLzw8edIGcvpJGrRk4JZzlxt
	IcG8k/VNBZvldkE67QfqiNAEtvOFwxon9cphBAt6YEPoAR+T5W1LOEfbRhgt1Z7N
	6xTCnBwbcqOZ1YvTCg7sRzz9A/R+jQk97hG0j6pFBbilHMEurJvU/PceTpJ5iWOB
	sX6rpbIapqMALb+ms7CgkRoxLGSP58IIm5QdohVLV72p+1p2SJeN0mjej7UDGkzy
	FAqYExcdO6xC7zED74dOriiuzpqY50pFGbod5UPHQiMrnA==
Received: from mail-oa1-f72.google.com (mail-oa1-f72.google.com [209.85.160.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtqshxue-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 17:48:29 +0000 (GMT)
Received: by mail-oa1-f72.google.com with SMTP id 586e51a60fabf-4ad5e0ddc90so3491818fac.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 09:48:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796665708; x=1797270508; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=K9xZpcS/PzG4q0WeZc2EOWZyOpm22PEi3lAn3A8lyDM=;
        b=H0jp2VmNRPTNppwI8AF0cAj2Qv+JLt/ZfTuRKJqpIMikntM6zUoghZIR3KtbZZztsk
         7D2vNG+S2OQOqoDZHxQe9DEBoK/s5uUnHKcQ+iYcnaW4KQczGzNFYTrtfJPGHZ9P2LP5
         0jk0ebzGoHQp9741seUnI+vw6mTAiyuygUWC7qfUZW/Wk6R7j5/ENsXBbv7uayUIc+go
         sFANvjWco1osoTLZVWugOQzG+mwilCHctz2b6EnNK2JUxLU7G0aWN660OD/vz2idiXBF
         ydtyhrni13AgpWJtcERi05Mr0wu8e1WGAFZZLRwAaFiKG0OdMuDPOEh/QugFg9AD5ati
         cWkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796665708; x=1797270508;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K9xZpcS/PzG4q0WeZc2EOWZyOpm22PEi3lAn3A8lyDM=;
        b=KQYZtyIhgb7537P3LUGMvD2eKgCssrMPhLmbSyHl+3VEQFp2UrKVu0r2QM9/b4nkti
         4JKl5LmC3HWQW9TP3r98RXqxxoKxQZGagR1f5MtaNzsddJkoAh1D4LLnBITmELs1+MG0
         pU3UJh8osietFdZZOIPYs/O+HIv4mDVAME25LPPapcjPZt6kB7CaQ3teIfxsLXgx1MOH
         8XF0xVq9OoBtjmPYsdXx7uMHoI4CVos+vydSTblpKwyGkAzc6rSouFKGXIt/u3aMejCh
         1fLVSgdg+DbVu3q3LxnUWAEjM7RG0Xi5EYRwlhr7FcctnFTU+47E82rbBDrZgcIqRC+O
         d0yQ==
X-Gm-Message-State: AB4q+uEXBf2nyLK/7pAPavpsOdSx1ezjie85cX+WpSBI424zdgRRHmsd
	gb2IpW+5qSm2YwbMlwt1l7+Gw5WS4QjhMBl2TIrysgUpqE6hCQQRMDd6n7TGKJBarUF6wisReEJ
	1KJuW/5A79njbWF7clVCCTAWhteYBCB1SBA0mBpKpyW54+bvIKokvOquBoftE72W4zlVL04Wy8+
	gOsg==
X-Gm-Gg: AZFdTZfVoytTHfWrJHX2VnWeAEwRcp69ZBI1UWw5ZIhhJzhZy1w5fFY7DACl/KLmkOV
	+WIydjWUz2ATGtHSbc7zUio1Wzn8rAyvtW70yDoo+n37QpArZ9fdQB9VvI0Z4qOFPHJDhfyf19A
	CKMx/bj17VgAh3HA7JoymjJe3GyivvjNq/ngZLehxjqnxQnUvUtvT6HOVbdwieflOpqoDXZ3UI0
	DItSB7DfA4eeAm+CW1svdt9q++uBAeYlAY64/W9iTT2CGLr0mjG6EjhUR3Cq/DOzUVeG6FkxAYy
	pG7oSUn7PfBOEjHqYyOvFXhhMOB+bzoVMSusoHxN0SJ8sPWySUSso9JZjn/MBNQFRzYFk0otkIA
	PklfwI1DxJX4LJxQYFt+jAFBkT9EVW1glQOhXzE/MUCVRQ1EEw4+3ee01aTp+moYz3IyrHRyXZl
	gsfcoj46ujmulB6r9EiCsr
X-Received: by 2002:a05:6870:702c:b0:4bd:cb76:ac0a with SMTP id 586e51a60fabf-4e3d5d32f1emr8697354fac.13.1796665708394;
        Mon, 07 Dec 2026 09:48:28 -0800 (PST)
X-Received: by 2002:a05:6870:702c:b0:4bd:cb76:ac0a with SMTP id 586e51a60fabf-4e3d5d32f1emr8697314fac.13.1796665707760;
        Mon, 07 Dec 2026 09:48:27 -0800 (PST)
Received: from hu-ashoraj-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3c097ada5sm7735310fac.12.2026.12.07.09.48.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:48:26 -0800 (PST)
Date: Mon, 7 Dec 2026 09:48:24 -0800
From: Ashok Raj <ashok.raj@oss.qualcomm.com>
To: Vladimir Murzin <vladimir.murzin@arm.com>
Cc: linux-arm-kernel@lists.infradead.org, catalin.marinas@arm.com,
        will@kernel.org, mark.rutland@arm.com, lpieralisi@kernel.org,
        ruanjinjie@huawei.com, liaochang1@huawei.com, maz@kernel.org,
        kas@kernel.org, Ashok Raj <ashok.raj@oss.qualcomm.com>
Subject: Re: [PATCH v3 21/44] efi/runtime-wrappers: Permit architectures to
 override IRQ flags checks
Message-ID: <axbxaMXmBveWEw7O@hu-ashoraj-lv.qualcomm.com>
References: <20261130155506.118408-1-vladimir.murzin@arm.com>
 <20261130155506.118408-22-vladimir.murzin@arm.com>
 <axCPAZm1kxz0nuOj@hu-ashoraj-lv.qualcomm.com>
 <4ec0e6d9-41f5-4d52-83fa-a4fffde41227@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <4ec0e6d9-41f5-4d52-83fa-a4fffde41227@arm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MCBTYWx0ZWRfX9qou9A9fwwqB
 PaBvB76KwpqfMwKy2fuxZ5yWAmA5+aCCGhNVZ7+2YVBeMFMAF1RLaEMOu1Ayy/KJPpJEce1gxlP
 E9IUuvij/ex3BT+Vs1Ipmi3LLd6xCLs=
X-Authority-Analysis: v=2.4 cv=SJfXx+vH c=1 sm=1 tr=0 ts=6b16f16d cx=c_pps
 a=Z3eh007fzM5o9awBa1HkYQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=lYi-47diBdWN1QV5bP8A:9 a=QEXdDO2ut3YA:10
 a=eBU8X_Hb5SQ8N-bgNfv4:22
X-Proofpoint-ORIG-GUID: 2j7BBfQsbFDF58KB8dXdFE78Uyb7ap7Q
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MCBTYWx0ZWRfXymUYa765EvGw
 slNWmN9TITAk5BE1kD4o3tSQGtKGcj5iRhaE+M7OuUR4RwcIszK4CjecrHCHXFxol8ZuRluAqjR
 ZgdzhobTWT/DOEify96KB2CDsPzj5IukLuN8cXB7Q0MLt0dUYyN1ttHfjlMiYS2xHhsTs7e6/zO
 OeNlFizlh3IT9B32O9pIifBPi2aYCEqhgmWLaJB9UWDK+aNhY759+2slcuNGWRUylA9XiQREozP
 o3SdFLQXaolkekIq8vb63EnGAlvrSYjIfz62tPlpUlcplCfxe6vZm+reNktspiCed/yG650+5eJ
 sSQNBmbWR6mli4giHP0M+Q+p+BHraAVLb4ICgHEwX+fHmXl1V9hvb1hOYFR89yWiqAvpcmExwHW
 Bvl6jMTQPP37mYtxt0iDHAhdtk1ZuYEa8Uer/pJ49sbpjh6AYRoIbvQfqjdJ9GSbM3Q6dZxl3ly
 jTs7GQNrNd4eFoh9WpA==
X-Proofpoint-GUID: 2j7BBfQsbFDF58KB8dXdFE78Uyb7ap7Q
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0
 adultscore=0 malwarescore=0 lowpriorityscore=0 phishscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070060
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_094830_036154_33646DEA 
X-CRM114-Status: GOOD (  17.85  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 02:00:35PM +0000, Vladimir Murzin wrote:
> On 12/2/26 21:34, Ashok Raj wrote:
> > On Mon, Nov 30, 2026 at 03:54:43PM +0000, Vladimir Murzin wrote:
> >> diff --git a/drivers/firmware/efi/runtime-wrappers.c b/drivers/firmware/efi/runtime-wrappers.c
> >> index 20d63d028922..4b633132f707 100644
> >> --- a/drivers/firmware/efi/runtime-wrappers.c
> >> +++ b/drivers/firmware/efi/runtime-wrappers.c
> >> @@ -151,6 +151,28 @@ static bool efi_rts_abandoned;
> >>  #define arch_efi_restore_flags(state_flags)	local_irq_restore(state_flags)
> >>  #endif
> >>  
> >> +#ifndef arch_efi_check_flags
> >> +#define arch_efi_check_flags(state_flags, caller) 							\
> >> +do {													\
> >> +	unsigned long cur_flags, mismatch;								\
> >> +													\
> >> +	cur_flags = efi_call_virt_save_flags();								\
> >> +													\
> >> +	mismatch = (flags ^ cur_flags) & ARCH_EFI_IRQ_FLAGS_MASK;					\
> > Should the above use state_flags instead of flags?
> > 
> 
> Nice catch! Surely it works only because it used in context where
> flags is defined, which also explains why build did not fail.
> 

The only useful thing in my review :-)

Also you can take a 

Reviewed-by: Ashok Raj <ashok.raj@oss.qualcomm.com> 

for the entire series

I don't have anything else until I roll it into my new NMI for external
platform interrupts and recheck them. 

Much thanks for keeping this alive and active!



