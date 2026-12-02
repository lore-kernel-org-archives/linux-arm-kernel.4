Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2ECE606A322
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 21:21:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gjr8vD4R;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hNUz+3CT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JOjsaXfQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=z8gnjv/UM4ImQY8OOuormJBN278/MPnTL+KXvR76+Sk=; b=gjr8vD4RixrHCJ
	y0sfeigPzmTwfKgv0X01c+Sf/i/RWE/9VOQt9t7MCJiHqeOJrnceOa4d5HCc1uZ+uBf3qzdgZec9w
	Srx2CoN8l3IYfFF8drGMJAFYbwHUOaGhB8E5UbxKQdyEJjr6V4RCzFZyjvQ+U4zkggEMhm00tysye
	nB3fOjJdYkB2xs44I8f7nxCQzzaSLJxUL1XOGZOQIgkWo1U6Q5cR7wCqNIF53VUdK6dbDyPe9vkWR
	Bx4sojoSFAIWusi3Kw/1YVNbAFIR6arTG456qAqNuGOthAV/G+5lnVGiwis4z25Ac+5vvhrL24V0S
	zQe/cKSYjnlkW20WBJ/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYrlj-0000000Cobg-0AMl;
	Wed, 02 Dec 2026 21:21:39 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYrlg-0000000Coam-3AnV
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 21:21:38 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2LGQSR2620643
	for <linux-arm-kernel@lists.infradead.org>; Wed, 2 Dec 2026 21:21:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	z8gnjv/UM4ImQY8OOuormJBN278/MPnTL+KXvR76+Sk=; b=hNUz+3CTbty6RBAx
	mtLAdKwLolDLgY/pILH5ydEhD85TSUBgDrnyEpW9WwwjH10XnDgXYQbbsT9udxfy
	RkiGe1mjkr6G3xfAUQ5KGZlh5lYpfQF01hF5DsQHA3a5yiiTWCK+t1JP3Gt9ncxT
	Cy9bvcCr+ukE85R8x4ldKF6hk++jbs7f2uRK2+m+uKTpqGEEMt9ZXIYVOtb4CmME
	HVEB+vshyxQQgugujQRfYHoShrDaQKXujXYul799cRixzv6HBnJAUAhUce5qyLI3
	DNjikTtxbA8gTOWVLg5wygA2L8JlFPXOAirGNhEaH13dvx3MSykTpBK6/7TpJmfH
	GnstBQ==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4janr71dgp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 21:21:34 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-139b62317d0so21067119c88.0
        for <linux-arm-kernel@lists.infradead.org>; Wed, 02 Dec 2026 13:21:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796246494; x=1796851294; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=z8gnjv/UM4ImQY8OOuormJBN278/MPnTL+KXvR76+Sk=;
        b=JOjsaXfQsLoYKdnq8/7KXAzoi2QYTfUtgGnOaGGoc7fLKaq7X7QHLva6779oQvVAsi
         DAxQaGQHbDY6y+amAOAq5Txse1f+DLVz9vG/r4LwXECbuw4GRA2RS7UQvxW1zLIosmTI
         m5iDDQ4kg/v2QUOasHVy57wthmcjIzdtPid2F+ZCWYpIEa50NFI7zWBfXZ6nM2+X1bhP
         sZkKGJ+N8N4LoiuAZolk6DX16Lp3inCF8SJlJbHdkXQ+v7y7kv9NTDha229jeLj9iFyC
         z35u8TQo6DIxE6HqrLclp0wYlNEHt9Or7IEZOXI0d2Z6DnPoON0ZfPSIkLXpNze3iSVe
         YDtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796246494; x=1796851294;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=z8gnjv/UM4ImQY8OOuormJBN278/MPnTL+KXvR76+Sk=;
        b=eXCO5iiWo1xMlMt+IDW4swH74XzapIb5hh2cIS0avc00aHlF3rFMGAohG6qUORC2jB
         DpFo9Aiiqc8X43H31UkspiRWg4hLNJ5JwMHfoLXO6EfEqdjdSnP1g3dLfBW5bq/XUHQM
         50WU8ptdqfz1Pxn4cHJ5rXbSRC4ocd6eVdYfMPuOL5wkj+7G0Ihew088yUmWryYONTfH
         juuooZl3WDbBd1RstskFPYbdOC0+j+u6ol6rgM9MvWybTUWP5L1CEn3isfHPALQ72P5c
         DWP8YuSL3Y8US5ed3ZX1BpVrIQTgZbkRvzlLyE+gLAhK6xc7cP3jOlnwHZD9TeDggOwP
         RdNQ==
X-Forwarded-Encrypted: i=1; AL+hErEx9LZAOSmPbk/7CAKwmGYUCIqVYMmtufMvQHMBrHk1J4eyBv2hhAOjbto3eicZh4zSC1r3dqyyPu9vzB8zh3im@lists.infradead.org
X-Gm-Message-State: APuU4Z+hjIeEEsSOch0WLlP+7RzdBxFfaQNAjPJzgt4DTbbxQp8fH+dr
	kK8NL/1cJQhKRzclam9dwfj/QpOTC0TNjH0v7fjyiffc1psyXght3AXWOWUk5MOiyWq82DFt3wp
	msc+Ky0+u+el2kDQqUUVi0zaSgbcPoyr+7dohYtfa8okQ8K5xPdUhTQJaQZIEKcN5vL1a2tjQQ3
	ozjQ==
X-Gm-Gg: AZFdTZeb/pRy/0g2O71E5S2SBjDPoVZ3uDRxXsulYg+mF1wPTnbFNzm2/r9iWIz58QV
	7hhZBx74v7KsvbPbmS+/pVxChKZoojVW8zAx3pIhAP7V0aTQmbJc7E4hI51mdODVDA7tC2bQS94
	VFCN1zZ+vImR4FvHLgvfPM42pd1KbJXjmafgsS9zpcF1O/33RXu0qUgAbIH5l7tgxtYxgUq7JjV
	RJTEpdX5HSYiZOAJCJcxNGggId0GXt4FEZWEy3izjtB5EvIGzydtprefAsJS/l7C8B0gmYDmoPe
	QL/0Pg11t7UTrup+xGE3KwMvvR0WFXR6BAQMEq5A9Z+8ov5dcOowMCZzPq0KieCzkS63ImXKvSw
	14bSEIygvtaU1BZ99DyUP5Mm5UY1Sw6rPx0HHD9ykzNwOFt8OIJ3hF0lXHyOh85gMNh2balKKNC
	eYjB7wDMMeXKpx10rHaa3r6O1RVkM=
X-Received: by 2002:a05:701b:2504:b0:1b5:b252:cd68 with SMTP id a92af1059eb24-1b5b252cfe1mr11176255c88.15.1796246493612;
        Wed, 02 Dec 2026 13:21:33 -0800 (PST)
X-Received: by 2002:a05:701b:2504:b0:1b5:b252:cd68 with SMTP id a92af1059eb24-1b5b252cfe1mr11176224c88.15.1796246492911;
        Wed, 02 Dec 2026 13:21:32 -0800 (PST)
Received: from localhost (i-global254.qualcomm.com. [199.106.103.254])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm156833809c88.9.2026.12.02.13.21.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 13:21:32 -0800 (PST)
Date: Wed, 2 Dec 2026 13:21:26 -0800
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
Subject: Re: [PATCH v3 10/11] efi/arm64: Add a way to detect if SMCC 1.1 can
 be used
Message-ID: <20261202132126.00003151@oss.qualcomm.com>
In-Reply-To: <10-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
References: <0-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
	<10-v3-22d1a1eb7d2e+17de-arm64_drtm_jgg@nvidia.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA4NSBTYWx0ZWRfXw2hetSCjkRwK
 sA56qIZjq3BgDPUansF5S5YmrmJiQtyvTSBgjcg8E7OvrWwA5VCZ8W3tA8goIoWD4CFW9s+VYRa
 7Mwvsm7cq7/ywlVZzwcoI2bESe0By8Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA4NSBTYWx0ZWRfXxdwg/PJezCCu
 CzXw2i9xd5fbPUhWXn5kLjOKFseEbIfbGRlHS9nZQcestSpilQnqROwkJpHodyKqkX94z1xSpTj
 bND0Bt9MMXDr6+Xj1ogP8dfcbMTPAk5GL0UFiaeLz/btZOJXoDKBBmm6QN3sqiT9ly0XkBbsqi5
 qF9lOFaDb84XHZPHRiPDsd6VQsZPLOxRhXMxm8YF7I+0ECbMndc/rQtXBJ57C1G/gsZSVQ53kqw
 lB9cAlvycaFjQ7Nh90yTo6smdag0YzhQf3ZlmIUuN02i1Gs8+tEWLCOlDQ/94jyp27yUpPfUQPe
 8WKwJ8ajuT6zF68Q/r053kyysTMFc2S4hJbtF5c1uhnPLf8XJXyEMj5L2BDsQq56JIGvw8wN12s
 Rcniei4RGO9dnNXUHQCJ9CyANYES0L9VYlesEYjtDpUO1Co0gDp/X+g9/WYIvb+u69WJGmcWETg
 k9GrNTsTIETjID2Gc1w==
X-Proofpoint-ORIG-GUID: UQMc-lTPnYUuqkpNR_0eHDEfKZOxwDfl
X-Proofpoint-GUID: UQMc-lTPnYUuqkpNR_0eHDEfKZOxwDfl
X-Authority-Analysis: v=2.4 cv=fYY4WEQF c=1 sm=1 tr=0 ts=6b108bde cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=WZJADADnZ8VQ7vuQ:21 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=Ikd4Dj_1AAAA:8 a=EUspDBNiAAAA:8 a=hxPuknAiZnPdgHUYtZ8A:9 a=CjuIK1q_8ugA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_06,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 impostorscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0
 priorityscore=1501 suspectscore=0 spamscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020085
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_132136_937717_7C3B2958 
X-CRM114-Status: GOOD (  32.54  )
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

On Fri, 20 Nov 2026 13:52:03 -0400
Jason Gunthorpe <jgg@nvidia.com> wrote:

> DRTM is defined over SMCs, but if the stub blindly issues an SMC the
> machine might crash. To do this safely and automatically, the stub has to
> extract the ACPI_FADT_PSCI_COMPLIANT (without HVC) from the ACPI table,
> then check with PSCI if SMCC 1.1 is supported
> 
> Implement a really basic ACPI walk down to the FACP and pull it out.  Be
> strict about parsing the ACPI. Put it in the drtm file for now as it is
> the only expected user.
> 
> Follow the overall design in the kernel and finish up with trying to call
> ARM_SMCCC_VERSION_FUNC_ID like the kernel does.
> 
> Signed-off-by: Jason Gunthorpe <jgg@nvidia.com>
> ---
Few trivial things.

Reviewed-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>


> diff --git a/drivers/firmware/efi/libstub/arm64-smcc.c b/drivers/firmware/efi/libstub/arm64-smcc.c
> new file mode 100644
> index 00000000000000..a722522e1af85e
> --- /dev/null
> +++ b/drivers/firmware/efi/libstub/arm64-smcc.c
> @@ -0,0 +1,212 @@
> +// SPDX-License-Identifier: GPL-2.0
> +/* Copyright (c) 2026, NVIDIA CORPORATION & AFFILIATES
> + *
> + * Determine if ARM64 can use SMCC 1.1 calls.
> + */
> +#include <linux/acpi.h>
> +
> +#include <uapi/linux/psci.h>
> +
> +#include "efistub.h"
> +#include "arm64-stub.h"
> +
> +static bool efi_acpi_checksum_valid(const void *table, u32 length)
> +{
> +	const u8 *p = table;
> +	u8 checksum = 0;
> +
> +	/*
> +	 * Nothing this code walks is remotely close to this large.  The length
> +	 * fields are firmware supplied and are used to bound checksum loops, so
> +	 * cap them to avoid checksumming forever if one is corrupt.
> +	 */
> +	if (length > SZ_1M)
> +		return false;
> +
> +	while (length--)
> +		checksum += *p++;
> +
> +	return checksum == 0;
> +}
> +
> +static const struct acpi_table_fadt *
> +efi_acpi_find_fadt(const struct acpi_table_xsdt *xsdt)
> +{
> +	u32 nr_entries;
> +	u32 i;
> +
> +	nr_entries = (xsdt->header.length -
> +		      offsetof(struct acpi_table_xsdt, table_offset_entry)) /
> +		     sizeof(xsdt->table_offset_entry[0]);
> +	for (i = 0; i < nr_entries; i++) {

Might as well do

	for (u32 i = 0; 


> +		u64 address = xsdt->table_offset_entry[i];
> +		const struct acpi_table_header *table;
> +
> +		if (!address)
> +			continue;
> +
> +		table = (const void *)address;
> +		if (!memcmp(table->signature, ACPI_SIG_FADT,
> +			    sizeof(table->signature)))
> +			return (const void *)table;
> +	}
> +
> +	return NULL;
> +}

> +static bool efi_arm64_smc_conduit_available(void)
> +{
> +	const struct acpi_table_fadt *fadt;
> +	const struct acpi_table_xsdt *xsdt;
> +	const struct acpi_table_rsdp *rsdp;
> +	u32 length;
> +	u16 flags;
> +
> +	rsdp = get_efi_config_table(ACPI_20_TABLE_GUID);
> +	if (!rsdp) {
> +		efi_debug(
> +			"DRTM: ACPI 2.0 RSDP is unavailable; SMC conduit is unknown\n");

It is long anyway, so definitely go longer and avoid that ugliness!

> +		return false;
> +	}
> +
> +	if (memcmp(rsdp->signature, ACPI_SIG_RSDP, sizeof(rsdp->signature))) {
> +		efi_err("DRTM: ACPI RSDP signature is invalid\n");
> +		return false;
> +	}
> +
> +	if (rsdp->revision < 2) {
> +		efi_err("DRTM: ACPI RSDP revision does not provide an XSDT\n");
> +		return false;
> +	}
> +
> +	length = rsdp->length;
> +	if (length < sizeof(*rsdp)) {
> +		efi_err("DRTM: ACPI RSDP length is invalid\n");
> +		return false;
> +	}
> +	if (!efi_acpi_checksum_valid(rsdp, offsetof(struct acpi_table_rsdp,
> +						    length))) {

Could use acpi_rsdp_common instead of offset in the combined structure.
Not sure it is much clearer though.

> +		efi_err("DRTM: ACPI RSDP legacy checksum is invalid\n");
> +		return false;
> +	}




