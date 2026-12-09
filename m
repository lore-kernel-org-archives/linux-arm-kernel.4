Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00AF2606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 10:55:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wkc/YWkO;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=NC5Y2lSM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=uNU5UeUOZt4rDxjYrsHiEIEmpcVl9TQyvmgZM2LUvYA=; b=wkc/YWkOLxWc9X
	5P8TUX11WwH5YWfJCS59RXx2u2n5YE9kaWVkV5P5SEsp2eBV07ojHbNCBRJB7LQhMHnZxS9AUanaA
	ROXFM6i9WY7wOlLJLGCgLseqHq4VDNvbaz1ZTt2aOKKbYoEicXBWWYfHBUl78gjmZglsxq8Uqtrpk
	7JlqaDvugYBUwP5sf68le+V9iSFbLyuP3+PE6JpPSWpUPi4QeYAmTZUm81Y6RtErO500fgNZ+LBpA
	yt818/1ly77lPvIa8aR4QVNVpgCgDuGkLienZuoSndkIqEqc6sWTakBfywWunZpFD2AzbdznsDd92
	C99Z+3rCyPOSYOnVKwXg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFKa-0000000BhGN-3Gxr;
	Wed, 09 Dec 2026 10:55:28 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFKU-0000000BhDn-4C3G
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 10:55:27 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 8EDBE1476;
	Wed,  9 Dec 2026 02:55:19 -0800 (PST)
Received: from [10.57.34.15] (unknown [10.57.34.15])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 467BB3F7B4;
	Wed,  9 Dec 2026 02:55:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796813721; bh=zvwH9avpl2aOGLrxeShB0AvAhKstKWeWlTpkZyFW7Js=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=NC5Y2lSM8poXSHm1OkCYsKLDSyIYCBGtviPIdtioF7YkllNZl6M4F9+lAGKq8IrNM
	 i9L+rSNNMwBPrZfVXthDyxZ3MGk+E+TVhNwval4QujXq1edNmOsN5TQ5YZiAq5GxFr
	 i/Q90bvVHhgiEQw7WNtBn0+vByf7PSra7Qw/LXrc=
Message-ID: <3dd2526d-9970-41ad-bcf4-594566c7837b@arm.com>
Date: Wed, 9 Dec 2026 10:55:17 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v19 3/8] qcom-tgu: Add TGU driver
Content-Language: en-GB
To: Songwei Chai <songwei.chai@oss.qualcomm.com>, andersson@kernel.org,
 alexander.shishkin@linux.intel.com, mike.leach@linaro.org,
 konrad.dybcio@oss.qualcomm.com, james.clark@arm.com, krzk+dt@kernel.org,
 conor+dt@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-arm-msm@vger.kernel.org, coresight@lists.linaro.org,
 devicetree@vger.kernel.org, gregkh@linuxfoundation.org,
 songchai@qti.qualcomm.com, Jie Gan <jie.gan@oss.qualcomm.com>
References: <20261117073305.3854951-1-songwei.chai@oss.qualcomm.com>
 <20261117073305.3854951-4-songwei.chai@oss.qualcomm.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261117073305.3854951-4-songwei.chai@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_025523_138745_F86BF01A 
X-CRM114-Status: UNSURE (   9.86  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-13.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17/11/2026 07:33, Songwei Chai wrote:
> Add driver to support device TGU (Trigger Generation Unit).
> TGU is a Data Engine which can be utilized to sense a plurality of
> signals and create a trigger into the CTI or generate interrupts to
> processors. Add probe/enable/disable functions for tgu.
> 
> Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Reviewed-by: Jie Gan <jie.gan@oss.qualcomm.com>
> Signed-off-by: Songwei Chai <songwei.chai@oss.qualcomm.com>
> ---

...

> +
> +static const struct amba_id tgu_ids[] = {
> +	{
> +		.id = 0x000f0e00,
> +		.mask = 0x000fffff,
> +	},

AI review complains about this :

" [P1] TGU can bind to TPDM devices — drivers/hwtracing/qcom/tgu.c:821, 
introduced by 0463370b7707.
      TPDM’s ID 0x001f0e00, masked with 0x000fffff, matches TGU’s 
0x000f0e00. If TGU registers first, it can claim TPDM and expose the 
wrong register programming interface. AMBA does not use the DT 
compatible to disambiguate. Preserve bits 23:20 in the mask."

Please could you fix this ?

Suzuki


