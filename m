Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0790606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 19:41:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=DCSHK3qf;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=T0eombE+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KUPBKz/m
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=RQnX+mmGZKiCwew/SUR+vTR+dB13B80DEFPMyc1a6/I=; b=DCSHK3qfhoeMwN
	wUb7QHIEqvzhjSKgDCyly5qYLeJkZ9kqrdjLoSLLOQGlWzIqR8Msc14W3J0p4MkU3VNkwrKWRQlLN
	pyj16DRUgLh95S3J2GbyaWM60ECkXnLSsSzX9rytZdooeX6pTCp86cIr8fn4hCwHC/dB1K3uQgSn3
	lWISyEw/a3M0BuNHScoEhdZgd5vAw5Y0sfTRg1wuBPOwSvObpRGFK3L5msiM36V1pV59zcCPYV6+W
	zjfBjNjXlO8XOhiNMeffO8gx0wEt3B8V3bwSYtczwqMZXkKjAjaNd+YLDsManKJLEhVML4exOgvMf
	qeUdQYI/ZT7OF2bq0yXw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYqD7-0000000CeJM-05em;
	Wed, 02 Dec 2026 19:41:49 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYqD4-0000000CeIc-2608
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 19:41:47 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2IuQgJ2496704
	for <linux-arm-kernel@lists.infradead.org>; Wed, 2 Dec 2026 19:41:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RQnX+mmGZKiCwew/SUR+vTR+dB13B80DEFPMyc1a6/I=; b=T0eombE+LdgBWIEM
	JjjEA1vN1QMdDjk5A4yuk4WbTTFVPbowdQCirRhVIH5Rd1P7IwNvd0OS5lwXj93J
	+hTl6TTFnfhoKBedaRu3lNcSXd737suVOqsP6MZIE6Am0tq8JfblkCt56GbzkkgL
	nMILnvuPVdCj2h8ezIG0q1jYjRi6Yv6t2SOnOrCmO1cZr/s4cvnBNRB/+w26adgz
	ZDSnyptIFjPdMnuSpCTyFWaABrnFEET3ZRdQQ8DGmY5xC4ASLntdOyUOFY7KoOG+
	wjPwYcR7RHUyMns4crEfW0XIWQBpRe5L3VCPyy7TVA/Ibu/f7419VJSHQvUVzDGR
	+5OVyg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jajuq1ww5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 19:41:45 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-386a0f79047so15258051eec.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 11:41:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796240505; x=1796845305; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=RQnX+mmGZKiCwew/SUR+vTR+dB13B80DEFPMyc1a6/I=;
        b=KUPBKz/m5okSMe1Nobj5bm/m+VgBTwb/F6BiM5wCbC3sec/79c8ZijTDHsR+ConsW8
         A9+ojFuhAllmhK2a2S3eJxIQ3Gfw9cc4CDokqrq5yBoaUZnom7hILq/JYPDYwBuyM/NF
         pk+A+cJW0ObSFd8yn5Vlx04rrWhDqkQC0qWUugoaqSbPE0a10PmyzAxOfDvEVCsuLXZE
         LSJD0bN+xMnAlBksV4gFfvMzeTrX1bywRBtLhPYIOUmNk44KpvqGIzGmME2cMuqneJT8
         pQVV5/Xsj0J5Gg0k5PNGQQo7IE5cF6ZUMS8uKXxiwYJFX3GQInaIFo17WLUiJH/7WOMI
         6Zvw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796240505; x=1796845305;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RQnX+mmGZKiCwew/SUR+vTR+dB13B80DEFPMyc1a6/I=;
        b=Uvu3hYS/Jk6LdCiIWiZc5TqIt2+uQwAw6wy46GTzJeXYt0GiyxeJ6Zzy7PIQZtvoHz
         Sw0nCWWYX0ejB+1E7OkponsaeA+4xe/kOYDwGN91ho8h1pusU4+iosIjMe7TcxM0mFfa
         ablmDu4Xs3eWJFw4nQZrAhm8mfd/gpayIkjgjawHKNyyl6yKDKyRTbOW715g6lI3i5wk
         REihIe8aGdriwnphJh98MH//KG6fOO/Brhxq76gkMG3qCwic2u+U52NGLKBgzc+RmSFb
         o53ub0WMhBl/Vcoq8WUb5bs6YlIvUs9rjei0OkOGpxZWs4FZaWg9T0GRd5Rb5XQaydBC
         ZjBQ==
X-Forwarded-Encrypted: i=1; AL+hErG56lbV0MK9pRrFLOFzAZAW1sdPBRF8YBVP5BD60qiERloN5NOLXXokrKOhLJoCmqramzCDAY8Ks4vn1GogQWuE@lists.infradead.org
X-Gm-Message-State: APuU4Z+GwL9snpJ1jZMToTsbjJQ/aORRKGlPp7tKN2NwgiPxU/BlRm6y
	1nI+81BF/GkukxH9k2zjhlfYo3rnLDx97maJMyUodFHrR6Oh5zEavjQhnuhbIkOtOz/IC7Hfvz2
	zLBJV82VkNzJYNeKZzjs7AH9ze6l0504rIEyn6us6yb8Vs8LPmE86ekbSdmICLv8+phHfCOxog8
	HeuQ==
X-Gm-Gg: AZFdTZcrI5ZRSkeTKIrTSUK6Am5olFBEJ8kYW37e4yqzz5YuiHeNr4lozjiEhxJms7A
	AbtYqj13AvdnIk8wUg1hKh2QEAqiJKWraUJYdfGWkUnvE8xZOfzNOgmwKVQFu0iykQ9JJi0qHyd
	ak4lngjk27cF0q42C55VIV1Givjn1oHosdNOprKTuJVZClTLDIXOpAzPhNk3VscSH75/meCqKa6
	+Zc8ktjROMWdV4amp+dBw+TmpIf1ySJJNJVK23A0a7dAuk1kOtoZYqWtSF9WiL/+J4kCImKABNF
	0bwzrs708ZA3kpRwNK+dpKVI950Gkn3s+Ldsp4Z517NQYbAXJT2JNIOl27n/V4xzCyj0wZK/shz
	nPukql0OhLfSnv9/EA+TgyujT2XPibkejuDh7d3bKmjTDjYRS03fCQ8h4nlcFV5X8J2TJW3Md5C
	flyALICeGPfPwiJghvgOvnhOv+ygk=
X-Received: by 2002:a05:693c:414b:10b0:386:9e32:a65b with SMTP id 5a478bee46e88-3869e32aac6mr39761709eec.1.1796240504699;
        Wed, 02 Dec 2026 11:41:44 -0800 (PST)
X-Received: by 2002:a05:693c:414b:10b0:386:9e32:a65b with SMTP id 5a478bee46e88-3869e32aac6mr39761656eec.1.1796240504013;
        Wed, 02 Dec 2026 11:41:44 -0800 (PST)
Received: from localhost (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c0c1dsm135235121eec.21.2026.12.02.11.41.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 11:41:43 -0800 (PST)
Date: Wed, 2 Dec 2026 11:41:38 -0800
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
Subject: Re: [PATCH v3 02/11] efi/libstub: Use free_addr/size as the arg to
 handle_kernel_image
Message-ID: <20261202114138.000076af@oss.qualcomm.com>
In-Reply-To: <2-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
References: <0-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
	<2-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=B8QsQ+tM c=1 sm=1 tr=0 ts=6b107479 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=Ikd4Dj_1AAAA:8 a=EUspDBNiAAAA:8 a=WqhlrvaR58K3jduf9mQA:9 a=CjuIK1q_8ugA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA3OCBTYWx0ZWRfXybgxvQOptLgj
 THRZE7zdFJ+b32q4LULpMLozOx4XlUi95Cu5mkkgvSmCyGmttrbVUjdaQrTFNwuHglWl5jOwZYC
 Fzsd+n4dNadFvA+MlPoE9P9qg8kW5zs=
X-Proofpoint-ORIG-GUID: HQXDYS6VgMNssPMYsPIS6tMwzjfbdPeL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA3OCBTYWx0ZWRfX+rhucw4ndgVe
 scDLfMhWU3XRbrMtvx2Q/xXLd7xw0hN0ZIsUmtqkGWU/7pt/KKIiFreivIxSkzwWSjdZWmq+Fxh
 fG0ocruuxC1xFzOvGR66OwNw0/XwPiAhr6YCCzHdRQ08vvvq3n4jcG3lkytHUxL+wXLDXCQSmrf
 Ca58S2xWHY1QxnwHIpO70bbIgY29x2E13zz/gCOWm7rlGaNhqsQUbdYdcD/47hbQjvfS16Fa62u
 z/cOdqIprbYRCIg11eOuqM67i51dEMKssEUpPXYlMcLuzr6HwUBJDzDsQa7nSGeiu8630W8kwOK
 4SNIha/v41gyiuMEhklR9V952+dplk9/2QEBS3flULhscCHVufE5VthTn4A7GbqdPg5slhMjBpy
 y+XjSNC0uo65+3kAPKPXjAa0mtUla96DO5H75jfJQSMTduyv5LZBF0JqG+Lx9RWqsYRWNz8SqUT
 404r+h79a8ltEWTq1Lw==
X-Proofpoint-GUID: HQXDYS6VgMNssPMYsPIS6tMwzjfbdPeL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_05,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 adultscore=0 malwarescore=0 suspectscore=0
 spamscore=0 phishscore=0 impostorscore=0 lowpriorityscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020078
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_114146_580431_C1160CC5 
X-CRM114-Status: GOOD (  36.41  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 20 Nov 2026 13:51:55 -0400
Jason Gunthorpe <jgg@nvidia.com> wrote:

> The only use for these values is to trigger a memory free if the boot is
> aborted by efi_pe_entry(), make it clear through the call chain.
> 
> This cleanly allows them to be used to describe something that is not the
> image in the next patch.
> 
> Reorganize efi_kaslr_relocate_kernel() with a efi_kaslr_copy_kernel()
> helper as clang isn't able to grok the original control flow once
> image_addr is only set by allocation.
> 
> Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>

One small thing inline.  I think the code flow is a little missleading
with the update of *free_addr and *free_size inside a function that
wasn't responsible for the allocation.

With that changed.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>



> diff --git a/drivers/firmware/efi/libstub/kaslr.c b/drivers/firmware/efi/libstub/kaslr.c
> index 7cf68a6123946a..2f1f3e19583def 100644
> --- a/drivers/firmware/efi/libstub/kaslr.c
> +++ b/drivers/firmware/efi/libstub/kaslr.c
> @@ -80,10 +80,30 @@ static bool check_image_region(u64 base, u64 size)
>  	return false;
>  }
>  
> +static void efi_kaslr_copy_kernel(unsigned long image_addr,
> +				  unsigned long *free_addr,
> +				  unsigned long *free_size,
> +				  const struct efi_image_info **image_info)
> +{
> +	unsigned long kernel_base	= efistub_kernel_base(*image_info);
> +	unsigned long kernel_size	= efistub_kernel_size(*image_info);
> +	unsigned long kernel_codesize	= efistub_kernel_codesize(*image_info);
> +	unsigned long kernel_memsize	= efistub_kernel_memsize(*image_info);
> +
> +	memcpy((void *)image_addr, (void *)kernel_base, kernel_size);
> +	*free_addr = image_addr;
> +	*free_size = kernel_memsize;

This feels like it's in slightly the wrong place.  The allocation
was what made these necessary to free not the copy.

Could we set those two just before calling this copy function?
Means duplicating these two lines which isn't ideal.

Or does that not avoid the llvm issue?

> +
> +	efi_icache_sync(image_addr, image_addr + kernel_codesize);
> +	efi_remap_image(image_addr, kernel_memsize, kernel_codesize);
> +
> +	*(unsigned long *)image_info += image_addr - kernel_base;
> +}
> +
>  /**
>   * efi_kaslr_relocate_kernel() - Relocate the kernel (random if KASLR enabled)
> - * @image_addr:		Pointer to variable carrying the image base address
> - * @alloc_size:		Pointer to variable carrying the allocated size
> + * @free_addr:		Pointer to variable carrying the address to free
> + * @free_size:		Pointer to variable carrying the size to free
>   * @image_info:		Pointer to struct efi_image_info pointer
>   * @phys_seed:		Random seed used for the relocation
>   *
> @@ -93,16 +113,15 @@ static bool check_image_region(u64 base, u64 size)
>   *
>   * Return:	status code, EFI_SUCCESS if relocation is successful
>   */
> -efi_status_t efi_kaslr_relocate_kernel(unsigned long *image_addr,
> -				       unsigned long *alloc_size,
> +efi_status_t efi_kaslr_relocate_kernel(unsigned long *free_addr,
> +				       unsigned long *free_size,
>  				       const struct efi_image_info **image_info,
>  				       u32 phys_seed)
>  {
>  	unsigned long kernel_base	= efistub_kernel_base(*image_info);
> -	unsigned long kernel_size	= efistub_kernel_size(*image_info);
> -	unsigned long kernel_codesize	= efistub_kernel_codesize(*image_info);
>  	unsigned long kernel_memsize	= efistub_kernel_memsize(*image_info);
>  	u64 min_kimg_align		= efi_get_kimg_min_align();
> +	unsigned long image_addr;
>  	efi_status_t status;
>  
>  	if (IS_ENABLED(CONFIG_RANDOMIZE_BASE) && phys_seed != 0) {
> @@ -111,43 +130,36 @@ efi_status_t efi_kaslr_relocate_kernel(unsigned long *image_addr,
>  		 * locate the kernel at a randomized offset in physical memory.
>  		 */
>  		status = efi_random_alloc(kernel_memsize, min_kimg_align,
> -					  image_addr, phys_seed,
> +					  &image_addr, phys_seed,
>  					  EFI_LOADER_CODE, 0, EFI_ALLOC_LIMIT);
> -		if (status != EFI_SUCCESS)
> -			efi_warn("efi_random_alloc() failed: 0x%lx\n", status);
> -	} else {
> -		status = EFI_OUT_OF_RESOURCES;
> -	}
> -
> -	if (status != EFI_SUCCESS) {
> -		if (!check_image_region(kernel_base, kernel_memsize)) {
> -			efi_err("FIRMWARE BUG: Image BSS overlaps adjacent EFI memory region\n");
> -		} else if (IS_ALIGNED(kernel_base, min_kimg_align) &&
> -			   (kernel_base + kernel_memsize) < EFI_ALLOC_LIMIT) {
> -			/*
> -			 * Just execute from wherever we were loaded by the
> -			 * UEFI PE/COFF loader if the placement is suitable.
> -			 */
> +		if (status == EFI_SUCCESS) {
That means setting free_addr and free_size here...
> +			efi_kaslr_copy_kernel(image_addr, free_addr, free_size,
> +					      image_info);
>  			return EFI_SUCCESS;
>  		}
> -
> -		status = efi_allocate_pages_aligned(kernel_memsize, image_addr,
> -						    ULONG_MAX, min_kimg_align,
> -						    EFI_LOADER_CODE);
> -
> -		if (status != EFI_SUCCESS) {
> -			efi_err("Failed to relocate kernel\n");
> -			return status;
> -		}
> +		efi_warn("efi_random_alloc() failed: 0x%lx\n", status);
>  	}
>  
> -	memcpy((void *)*image_addr, (void *)kernel_base, kernel_size);
> -	*alloc_size = kernel_memsize;
> +	/* Try to use the image in place */
> +	if (!check_image_region(kernel_base, kernel_memsize)) {
> +		efi_err("FIRMWARE BUG: Image BSS overlaps adjacent EFI memory region\n");
> +	} else if (IS_ALIGNED(kernel_base, min_kimg_align) &&
> +		   (kernel_base + kernel_memsize) < EFI_ALLOC_LIMIT) {
> +		/*
> +		 * Just execute from wherever we were loaded by the UEFI PE/COFF
> +		 * loader if the placement is suitable.
> +		 */
> +		return EFI_SUCCESS;
> +	}
>  
> -	efi_icache_sync(*image_addr, *image_addr + kernel_codesize);
> -	efi_remap_image(*image_addr, kernel_memsize, kernel_codesize);
> +	status = efi_allocate_pages_aligned(kernel_memsize, &image_addr,
> +					    ULONG_MAX, min_kimg_align,
> +					    EFI_LOADER_CODE);
> +	if (status != EFI_SUCCESS) {
> +		efi_err("Failed to relocate kernel\n");
> +		return status;
> +	}
>  
> -	*(unsigned long *)image_info += *image_addr - kernel_base;
> -
> -	return status;
and here...
> +	efi_kaslr_copy_kernel(image_addr, free_addr, free_size, image_info);
> +	return EFI_SUCCESS;
>  }


