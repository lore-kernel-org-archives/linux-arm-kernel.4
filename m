Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7676606A32C
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 21:34:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=o/CU2/KK;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gvGkwi2S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aUMRln6U
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=omqYWhVqMOT50g1k6P+qZSjcEmapQunIcBNENfkNHQM=; b=o/CU2/KKExm0/4
	FFKdouRbkNVlShxWt0o0Xd3ZbfVgmspvaheFLt20JlGzDoN/puoP2DSgO60Z9VYxQAN3hKBBtmG64
	MHFQeru5a1zPAZ92Dd/6U2iqXP/ez/Vu19LHVg8oWKKLH3Jwmyq4O9J1l84xJo3EoeKelPyNjek9n
	tQyQqwZQq6pMjO5D7k9Q2ap8MNN1DXwzpXWcH27G+YWe/aSccDC9VWfD8bcK8X7Bjo9IKMf7JLjpu
	mpk41PaPhzv3LsP+AG/gQQGbOJofD0RWuD/MG2bSmHwkZ8rgQJ88iGluRwJv2aF8ezqBSPUoz0j6/
	yjDzYS30eCypnmt1fwKA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYryB-0000000CqAo-0Ww9;
	Wed, 02 Dec 2026 21:34:31 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYry8-0000000CqA6-3oJG
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 21:34:30 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2LGaSA944220
	for <linux-arm-kernel@lists.infradead.org>; Wed, 2 Dec 2026 21:34:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	omqYWhVqMOT50g1k6P+qZSjcEmapQunIcBNENfkNHQM=; b=gvGkwi2SR3qzO3WZ
	t1FnAT0htujBdlcOcrcWa8gI5WW+pCDOW8KUPk3NzsAjMenWbR5nQnjUYTeWZ2MZ
	M7kUP1ecLoTJk0eWaG6p7ChTB9ncssUYgVyGq0uDXikGwuAaUPkEX6kOJ4UGKtXD
	OlNGHru8wTg9FugIzFERTyGaYwXzK7Hw8av0ugjSBanzhiM5Hw4jjnp6DaXXCWMG
	/EtZPzBbun9qI94fAQjwxSsyXsV+41D8KQMOjwC+1C3sao+aV86qAF6YYL6QqgxW
	lq3lGVW1I+euUYIBneHIPPXH8nZ87jSwBoWql9DtUL0WDiB0JjGI3O0kHvvQNEsH
	21FEgg==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahbx2p88-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 21:34:28 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386b8624cf7so3408332eec.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 13:34:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796247267; x=1796852067; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=omqYWhVqMOT50g1k6P+qZSjcEmapQunIcBNENfkNHQM=;
        b=aUMRln6URzaxM11tVcqQovDaP5gJxzA3HdS4I6za3dPpYU7ZThpEwmdvv/bEk+Q3p2
         pH810jBE/CaRizk8oynq/HKukHpQ8W0fngmFNso0D/VGPQF8lPIR6Dj0vTAXsoX4WRpi
         qyGdYwXkgfPxSQyFHvO32rSfHPhHUvLBqSVo4/HiYmg4dDVGgA8juljazgySWo6XCsC2
         40ZLXKltaznC+WsJB8dJFDx10XLxu/LqS1wcomaKVqy+wvlJVjTIj+mgbcfjRh/Sj2HB
         3eHresGNna1CBkg7LdvUgjuvxH/6OmMEqbt/DGGkbgxv9unY9P8XaEcvbNXwzco6/OJS
         370A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796247267; x=1796852067;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=omqYWhVqMOT50g1k6P+qZSjcEmapQunIcBNENfkNHQM=;
        b=OPrsMJo9zt4dc3fImQ/qsvcPuW0hNfbGH8y61IEOsRwztw+Xpim2UGcwGQZuqWfAEc
         ZylW9VWvpkSNLe8RiEa34dO2/D5s7YekA24zRkHWMpmGvrgPzv8DW2n7uRcT5cLNhard
         xA//GEs7+Q4W0VvXMVZ32eA/cG9Q/Lqg3TOTfuAOaInh6BE1xMubjuDxhbgnunR+/tu+
         aIy40i+II+ixuPAzvBYA1OMdEKB8w8DCDHB0WemaneXK1CifdHbZDg2XpVxo9pLg402g
         Y+J7TznmV9AjKPZzgf3Fb3ivuZ8Ovy+RaBVLaSKxIDV7yUUUrBKxth4KvFuJURDSNxkE
         YiDw==
X-Forwarded-Encrypted: i=1; AL+hErERGEw4KwDokClD6KUhN/IOkalWOo8haZKTkxdqXS8WxagnH2I+bkdsfRJZQH7EEy+xWyrLCvBQt5fU23ZFp64m@lists.infradead.org
X-Gm-Message-State: APuU4Z/vhlmCwD5+zLL0a+JY8qEAiBAuOAH1dRQ9XTuXrd6JYbkaaHMU
	U8UrHke6Ge5jQ41e3ecsCzAWiP8SzBzJA5KYul4XJwoZbOqaoMHR2bHVF7li4GpbnraANuU5vPB
	4hxsEtRuwp9YouP6kFy4KyUwIHGWribOgoexKQWlwwU4BLyudoEUnKYQB4PBC/fRgUPEBoetMsq
	fRlbJOJ2XLZg==
X-Gm-Gg: AZFdTZfDXERb+93SJ5Jh58voSfeaWraI+CrVltsbEm73vtWtA3b1MhO5tNuGr6wMtBn
	Y1CUWzggub8NYWjn0jDRsAtUpPwxBg//kzvwl0fq8jz0za3WCbCbtVJBkuiad8HRfpR1/56oz3u
	mBIoCteyVXiNBjTFpRluR4AEWza0rjF+XM87KFaRl9yrOGWkCVVT7sf1lirUajU7T88KGFKQxTz
	neasMGpJWn19et06NHjx2jLThAkAdfTeLDPd0nRjqy+lj3a3ut12Av4nT6pkc+gCf/g6u9ICHlg
	ueURZsYntQZKvLT7W9yqYeV/SkVLuTVZBz+q8PjZ5V7+cWXyxZ2KL36s3vLHiSdwXwqlPJj2+GC
	SEYGvovcBK0O2JFicd0XoV5WjK7x/oCxm4EW+a9aXtG//KCsLUGdmDMM1LtxQpMypKBySlgCfi4
	smRUQL5SqlpAy8P5KLWCNt7P20isk=
X-Received: by 2002:a05:7300:d108:b0:386:c6dd:2616 with SMTP id 5a478bee46e88-386c6dd29ffmr26366034eec.41.1796247267441;
        Wed, 02 Dec 2026 13:34:27 -0800 (PST)
X-Received: by 2002:a05:7300:d108:b0:386:c6dd:2616 with SMTP id 5a478bee46e88-386c6dd29ffmr26366007eec.41.1796247266979;
        Wed, 02 Dec 2026 13:34:26 -0800 (PST)
Received: from localhost (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm47454691eec.27.2026.12.02.13.34.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:34:26 -0800 (PST)
Date: Wed, 2 Dec 2026 13:34:21 -0800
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
Subject: Re: [PATCH v3 11/11] efi/arm64: Implement ARM64 DRTM in the stub
Message-ID: <20261202133421.00005177@oss.qualcomm.com>
In-Reply-To: <11-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
References: <0-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
	<11-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=K5+3jCWI c=1 sm=1 tr=0 ts=6b108ee4 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=Ikd4Dj_1AAAA:8 a=EUspDBNiAAAA:8 a=RkTgK740hJReAd0VgacA:9 a=CjuIK1q_8ugA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-GUID: byHzKFRrhDlMtivpOK4G0CJeSWIbjwI3
X-Proofpoint-ORIG-GUID: byHzKFRrhDlMtivpOK4G0CJeSWIbjwI3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4NSBTYWx0ZWRfX7VXp18uBh8Zh
 QiBbrhZ9O+9dlIZp4P9K3NkPWHfuytT7cJ5JgKpdKhcBRWkKz9GDooNf9LEsXep4vuuOHyKE2Lx
 UM1p98XIF7y8mqCkTzyeN+MUGPly0NY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4NSBTYWx0ZWRfX/c4LwKZh/nho
 wOMkoUI1GTaM87STcMe+0XT3tL+dgxDZXgbICHO/6/bpw5FSzurcbj5/gK6COgnk8fTpy+0WoNw
 zMVj29XAn4LNRVGTtlLYVJNHs3blm909d8esTs5PoCg0z4Q0PldZSwXNrNFGXy82NWwuBvdxdpB
 1Y/mVp9vIvl3H7TfWAQ2zczvzdsNcZXYm6lER9nw1B8ub4OKaFV6C4U4IEUiF16pquQOHmKIecN
 ZiScfzQFApDHZWVu0s2t4k4jHJIeqzvLuO/GfOaX7uy5zSmAPP+eE7iuyfcNV8aOrTFXiJqsysS
 NreboJT1VkuCBGhChCKLglamPTGj/iM5mFm4yhWewZ6WAN/9u2rCHZegEIDCY8e+dCT3VL9rN4s
 ksuCK+HvacaxCAqBZUgXOC1NedW7obW2DgdMYYX5PDtGl2wGs5qaXL7A6x6o/rLXleRc8n8s2vu
 kNMs++FO5b9V5OJCAEA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020085
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_133428_983428_E26E32E6 
X-CRM114-Status: GOOD (  24.90  )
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

On Fri, 20 Nov 2026 13:52:04 -0400
Jason Gunthorpe <jgg@nvidia.com> wrote:

> Provide an implementation of the CONFIG_EFI_STUB_DRTM protocol for ARM64
> DEN0113 >= v1.1.
> 
> First, it queries the FW for support and collects all the
> information. This is needed to compute the extra_size, which comes
> from FW reporting how much memory it needs during the launch for the
> DLME Data and DCE-owned data. The generic stub ensures there is
> trailing memory after Image for this.
> 
> Then the DRTM_PARAMETERS launch structure is computed using the
> offsets in the efi_info.
> 
> Finally, the stub does ExitBootServices and calls the actual launch.
> 
> The feature discovery process is deliberately fairly verbose to help
> debug any FW weirdness in the field. Enable it with efi=debug
> 
> It looks something like:
> 
>  EFI stub: DRTM: interface version 1.4
>  EFI stub: DEBUG: DRTM: TPM algorithm 0xc, TPM hashing unavailable, PCR schemas 0x1
>  EFI stub: DEBUG: DRTM: minimum DLME data 73728 bytes, Normal-world DCE 0 bytes
>  EFI stub: Decompressing Linux Kernel...
>  EFI stub: Generating empty DTB
>  EFI stub: Exiting boot services...
>  EFI stub: DEBUG: DRTM: will launch, selected launch features 0x0
>  [    0.000000] Booting Linux on physical CPU 0x0000000000 [0x000f0510]
> 
> Eventually the launch'd kernel is going to require built in crypto
> libraries that match what the FW is using so it can validate some of the
> information left behind during early boot. Refuse to launch if these are
> not built in and build in the most common ones from the ARM64_DRTM
> kconfig.
> 
> Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>

Naturally I focused on the important stuff - see below.


Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>


> +
> +efi_status_t efi_drtm_prepare_launch(const struct efi_image_info *image_info,
> +				     unsigned long fdt_addr)
> +{
> +	struct arm64_drtm_handoff *handoff =
> +		efistub_drtm_handoff(image_info);

That is under 80 chars on one line.

> +	struct arm_drtm_parameters *params;
> +	unsigned long measured_offset;




