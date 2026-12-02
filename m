Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7637A606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 19:48:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CjE9tQxh;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jYYq1S3G;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=L/paAbOn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=76h0XKxypxm3EKnSvrg6vIfd0lYVLzZ4oUu2ZbkvaPg=; b=CjE9tQxhTT0rJa
	mkIe9YDkJKfCRLyZ/yWzyIVsaDiCoqTgzzzvPDy1q5FkfBaw89Is3RmNSnLoNN1rZYuOGrPTT9duh
	4o4byDdeT/+zcZXnao3knY1smWieS3fYSOEYfU6svUE+KBMKTHsUCZewvYa+UfpWWrVVMzOFs3z7v
	cTmV/mpi7U3n4MIBFFBUzfW1AXbk63Zxz2bHL57fEb9yBEw8h4+8Oj95rF4WNyxuVO38HGkG5zKl8
	lVC7PUqKziHdzH/HZ+6XOlkYfCM0yseO5fRqibj19QxGFjzbpxtXjYAxZkbQ6j5Zitlr9Cz6w7xB0
	dvAksjowwD6+PPjyc9cA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYqJq-0000000Cejw-3U52;
	Wed, 02 Dec 2026 19:48:46 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYqJo-0000000CejD-1DOd
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 19:48:45 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2IuKQ82496240
	for <linux-arm-kernel@lists.infradead.org>; Wed, 2 Dec 2026 19:48:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	76h0XKxypxm3EKnSvrg6vIfd0lYVLzZ4oUu2ZbkvaPg=; b=jYYq1S3GRZHefD5/
	9yzh2DXZhF2f76im/kCz98FBsJ3ARrjJmtNWZbKtsIwnTr7kA/ybgQI/sf4bk45I
	d9h9z55dVmvOD1mR7BJupEaRm8wnU4bUr0gYCYine3aFuqZDeI4Gq/sHtemRHodP
	FGD4WIkEeRAqhYqUBFRPpAuHngvBZsJzp7gcL4XlTlOL9Tyo+kgWoLmZmWFPqqEM
	aRuhbZvHAAJfM8bBObaEWUb9+mXLDt0VPp8eyyWksRHl4PKblUI/IeiaJ5DTXYnq
	1ClPOZQDbkWaTX74W5F5/WmGq63KD6tvfYT+LvY5qXSj3odf56fOVIeaPHPAT0d7
	+ZLVeQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jajuq1xp6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 19:48:43 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-33713e5e6daso19828485eec.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 11:48:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796240923; x=1796845723; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=76h0XKxypxm3EKnSvrg6vIfd0lYVLzZ4oUu2ZbkvaPg=;
        b=L/paAbOnCZq+yf3TeiN1gbc1S9oiGvvJr/S02UrwmfEkmTnZikLzbfdNaWgvKaF7kz
         LHZG7UiNO82i3MfPiBC8Q8SBoY8P0gqMwVqeSEwJXkH1DKOaqzXKPWTHQA+dbSoonTq0
         3ah57fCas78X8KNFdFkyln90ER9MY+gAzIF2T3LTXXvqaGopWC4MoVit7lKwirijBAo8
         /4V7D9AM4rpMlqAd06RUV/YvoaxPMZUIoibRpd1bwutPXeqaTh9Kx58GW+XgRhIcoIIJ
         jUjel3eZN9gNo4lng+gQyd87lDBBoytwUlwLkOKZemXZmim7ut5PXPml31HHaPv3w8gz
         aT5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796240923; x=1796845723;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=76h0XKxypxm3EKnSvrg6vIfd0lYVLzZ4oUu2ZbkvaPg=;
        b=S494qIcs/cJgR5FPyYrFMu0BUDm8U4UrAgipIADmMABXYmCWUMZ1Gx8MDP4san0yie
         3e2WbJtC2haDtJXGIIhI5wVvAfGmuz1BCuVPyPJko+oQLBuI33eC6OoxYGJvttV076yA
         vwGeUHje2u25u0t2j6uwCHfEI/1K1W79sd1x6/6191tFT0Kx2Pa1aGIZFoyjNiN53bSQ
         M/oUa4jW/+5LPOvPI7e1vMv7GUQjHFS7mkkjYe8mI2YmoPuVX17Y45Yr1CfyEiO0a8Jz
         BL1BD6cSNAryAK4C0rZ/yX71KuFiv8illdOA316W4FdHvjqZUkwAKl2F7rAnxa2Qvh4Q
         2BuA==
X-Forwarded-Encrypted: i=1; AL+hErGmOgyO6jCIlVVgPLWarxBPlWRpYnIYTKvzOsOggQKVEq8JCzGTpfmNrgK6sLLEHWXBvc5gLvazKAH3UORYgWpX@lists.infradead.org
X-Gm-Message-State: APuU4Z/saqkPZ6QLe7bxqMjj0TC4QIpHA2943bKQCLUEuDrj0z6GOs8v
	ERrjr1e7R0qeYlAYU35fM9sVQRt7Ya4pmKKGGZuXUH+5t0sV6kSpA7MO5HItn4fhvItkaKxvAC2
	OlE+tU8dtFqFqMlJaeCOxrlidOMBijAKW2ZNIc78Zd2YybLfo9t2kS7h3XurWESQMhT3XlbLOc3
	raKw==
X-Gm-Gg: AZFdTZdUYScaZnmNQ5KP7ftyBcRJyuleK+TQFLT82jinrl+bAF3ZtnNvMenjY6xrKDx
	ktN7sx9y8UQJK4XlclBSQJ9lu3IjFBSeMdABgoYv6ZNrmbcpejkGDGsbPbLcxEK4FGTOE95rrtC
	y0rzcDdvaaNilM5q9UWvxDvVFLoMcSYvnnMTrh/i8sxggK8fEhq2xLGCyjbUWULA4UPrQ/+36no
	x2ZBoQBHMYa8qHbngZLpXMdfmzLzCvn70BLcpa6ZaeiUJN1w1gwko51wwuPz3NWHB4IEJPN77xK
	dAkRoIS3S0BfpPD+jYA3dvfX6G5+qA2f0KbdBwUHe8RVpDz2TyJGfRXe+ZUsPyjDFQlS+NIb24/
	ePA7HpK+4eVYyQ/injhzhNZmOXvvou/paGtV7Kzdo4iDpTjEF0BujZtJeh4d/fpXuFnPD+koluS
	wC/iiEqlw2IrOGSEVb70nlQDtbDOs=
X-Received: by 2002:a05:7300:bf11:b0:36a:15cb:30bf with SMTP id 5a478bee46e88-3856fe5971amr42823167eec.13.1796240922793;
        Wed, 02 Dec 2026 11:48:42 -0800 (PST)
X-Received: by 2002:a05:7300:bf11:b0:36a:15cb:30bf with SMTP id 5a478bee46e88-3856fe5971amr42823124eec.13.1796240922096;
        Wed, 02 Dec 2026 11:48:42 -0800 (PST)
Received: from localhost (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386c7c62a91sm83117845eec.17.2026.12.02.11.48.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:48:41 -0800 (PST)
Date: Wed, 2 Dec 2026 11:48:37 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Jason Gunthorpe <jgg@nvidia.com>
Cc: Alexandre Ghiti <alex@ghiti.fr>, Albert Ou <aou@eecs.berkeley.edu>,
        Ard
 Biesheuvel <ardb@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Jonathan Corbet <corbet@lwn.net>,
        Ilias Apalodimas
 <ilias.apalodimas@linaro.org>,
        Justin Stitt <justinstitt@google.com>,
        linux-arm-kernel@lists.infradead.org, linux-doc@vger.kernel.org,
        linux-efi@vger.kernel.org, linux-riscv@lists.infradead.org,
        llvm@lists.linux.dev, Mark Rutland <mark.rutland@arm.com>,
        Bill Wendling
 <morbo@google.com>,
        Nathan Chancellor <nathan@kernel.org>,
        Nick Desaulniers
 <ndesaulniers@google.com>,
        Palmer Dabbelt <palmer@dabbelt.com>, Paul
 Walmsley <pjw@kernel.org>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan
 <skhan@linuxfoundation.org>, Will Deacon <will@kernel.org>,
        linux-integrity@vger.kernel.org, patches@lists.linux.dev,
        Piotr
 =?ISO-8859-1?Q?Kr=F3l?= <piotr.krol@3mdeb.com>,
        Ross Philipson
 <ross.philipson@gmail.com>
Subject: Re: [PATCH v3 03/11] efi/libstub: Have efi_kaslr_relocate_kernel()
 handle extra_size
Message-ID: <20261202114837.00004961@oss.qualcomm.com>
In-Reply-To: <3-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
References: <0-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
	<3-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=B8QsQ+tM c=1 sm=1 tr=0 ts=6b10761b cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=Ikd4Dj_1AAAA:8 a=EUspDBNiAAAA:8 a=Jw3Q2Ysju7ncA0wcSGUA:9 a=CjuIK1q_8ugA:10
 a=ZXulRonScM0A:10 a=zZCYzV9kfG8A:10 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3OCBTYWx0ZWRfX1t45Ii7obFee
 KNzXwu5l2lV8GpCLSTSz+47NkRcLpLPQBXwwCPISTFCmh50dQb/cYhC/RDwU8Rp95JpcOgglo6z
 cLbLFiYl2jL1EaqdAHLONkElfqN5ufo=
X-Proofpoint-ORIG-GUID: HTfWnEI3kTwkoJbaoPCeEFg99_8frGS3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3OCBTYWx0ZWRfX9gE3HM6AL/x5
 ZftXGA27cFOwOsb1/XNXic83xEYk6V1lyHXsVACoeCqqsoS0Eelhs1GqLsidlkp0I9eh0YEjrAr
 fxy3tiQaKAhBaRKdYZ94hr87tY5HlDsqn0Zh8aAfiUYPDnRfJq+1fJp6xdC2R3whociA9iMGsyj
 jEB/GP7CDlprB/ZOzCmOCUmVx6Pjps+GiwrAPFhyaEhszoBBVYyzSlV3SE1M0VOSvxL2WbSO7U3
 ZKw1Yn2g/7s6WfR4LW5nEOxTlvUUQoeSNg1GRmVjpJ7Cq30AIm/mCdrsDybGZRf8/bWyW7IrDE9
 2NriTnchu74i3dkKM7uLennhzWYNI4bqgYIOgfCG/lFvHCoXa5Mk9QxdOMGw47/uQgUFewqNLmd
 OdmdYP/qbdwb1HG5fIFMWH88gt1el5JQHOd3ZNOgxHXCx9/uZw3aZA2M6H+TM7p6w6Ar0hvmQ7+
 bfUIv7yC02lDHvF18fQ==
X-Proofpoint-GUID: HTfWnEI3kTwkoJbaoPCeEFg99_8frGS3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0 suspectscore=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020078
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_114844_364273_9E4C6D21 
X-CRM114-Status: GOOD (  16.28  )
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
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 20 Nov 2026 13:51:56 -0400
Jason Gunthorpe <jgg@nvidia.com> wrote:

> extra_size is additional memory required that must be immediately after
> the image.
> 
> There are three possibilities here, each a little different:
> - relocating for kaslr, just request extra_size like the zboot flow does
>   when allocating the random placement from EFI
> - in place, attempt to allocate from EFI precisely after Image to
>   confirm nothing weird is there, failing that
> - like any other error with the in place EFI location allocate
>   non-randomly with extra_size included
> 
> Adjust things to use a kernel_allocsize which is >= the memsize computed
> from the image_info.
> 
> Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>

Comment on patch 2 follows through.  Assuming you'll either resolve
that or convince me otherwise,

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>


