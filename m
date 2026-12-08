Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8ECA606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 19:13:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mP072lC4;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=uWeZsa4l
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=QNDbrRzTe0FhYr4K8AzOc4Q3WoDE6KoO3N0MNpsF6pw=; b=mP072lC4PqxmPb
	LmnFhhUjIHd1N0vdSaMC9Nx16ik/RRcW7H5p92STDiie+kKHzNf6mH2wYV0rw614Dcfl5HUxNkYBi
	39dzv7Lr4fK7Gsx5/NKvqkbKysa7YrQ3Y4b2+azsXZz0TqUql5om/Athz5S8n++XUeHtdkxdxgmWE
	q67KcXJqFdv8Wxz6OqaVkfP3mXT3wEtua2usqUyvuPtdf5y28EO+S8cZzJh7cebc9GxES2aCPePZ0
	xqDYZIU+gO6cdzECCddVT0BxbXEbjLMCvmVZ251+rjC1KuvL3pRFDTVA+uHkHkY30BWw/1DvMDKPr
	O75aVOphjORiUrC9NXhw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0ct-0000000A6XY-3b5l;
	Tue, 08 Dec 2026 19:13:23 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb0cn-0000000A6UG-1YAS
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 19:13:19 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CDE6E1477;
	Tue,  8 Dec 2026 11:13:12 -0800 (PST)
Received: from [10.57.32.231] (unknown [10.57.32.231])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 898583F632;
	Tue,  8 Dec 2026 11:13:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796757195; bh=G0aROZZfHUvgZo5/RAL4cKtE4+JSqoxPtB2hYsC366o=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=uWeZsa4lHKSmoy/OKB/YWaf8EjlOVSlaVxO3a8yATt+H3pZPY+pfnOGT1Mc3p/aNP
	 T/nRKRryd+jGsB/wXhj70P4qBvdCzjOUX22P9b3N22NKDkmJEvcI1nbiHtFYjrzXNQ
	 4EPPwOQ/0XqUJsXt/OUwf1R9Xq5Zw1bK2lb7aL0M=
Message-ID: <56b6dda3-e90b-42c3-a8a3-5e55e27ea84b@arm.com>
Date: Tue, 8 Dec 2026 19:13:12 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v19 2/8] coresight: Move CoreSight management register
 defs to linux/coresight.h
Content-Language: en-GB
To: Songwei Chai <songwei.chai@oss.qualcomm.com>, andersson@kernel.org,
 alexander.shishkin@linux.intel.com, mike.leach@linaro.org,
 konrad.dybcio@oss.qualcomm.com, james.clark@arm.com, krzk+dt@kernel.org,
 conor+dt@kernel.org
Cc: linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-arm-msm@vger.kernel.org, coresight@lists.linaro.org,
 devicetree@vger.kernel.org, gregkh@linuxfoundation.org,
 songchai@qti.qualcomm.com
References: <20261117073305.3854951-1-songwei.chai@oss.qualcomm.com>
 <20261117073305.3854951-3-songwei.chai@oss.qualcomm.com>
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261117073305.3854951-3-songwei.chai@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_111318_532966_345C2103 
X-CRM114-Status: GOOD (  12.88  )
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
X-Spam-Status: No, score=-12.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 17/11/2026 07:32, Songwei Chai wrote:
> CORESIGHT_LAR and the CS_LOCK()/CS_UNLOCK() helpers implement the
> generic ARM CoreSight Software Lock Access Register sequence, which
> is also present on non-CoreSight-labelled components that follow the
> same architecture (e.g. the Qualcomm TGU). Keeping them private to
> coresight-priv.h forces such drivers to duplicate the exact same
> definitions instead of reusing them.
> 
> Move CORESIGHT_LAR, CS_LOCK() and CS_UNLOCK() into the public
> include/linux/coresight.h so they can be shared outside of
> drivers/hwtracing/coresight/ as well.
> 
> The remaining CoreSight management register offsets (CORESIGHT_ITCTRL,
> CORESIGHT_CLAIMSET, CORESIGHT_CLAIMCLR, CORESIGHT_LSR,
> CORESIGHT_DEVARCH, CORESIGHT_AUTHSTATUS, CORESIGHT_DEVID and
> CORESIGHT_DEVTYPE) were still defined in coresight-priv.h, splitting
> the 0xf00-0xfcc management register block across two headers for no
> good reason. Move them into linux/coresight.h too, next to
> CORESIGHT_LAR, so all of them live in one central place.
> 
> Also add CORESIGHT_DEVID2 (0xfc0), which is part of the same register
> block but was missing; it will be used by the upcoming Qualcomm TGU
> driver to discover the number of implemented timers/counters.
> 
> Suggested-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> Signed-off-by: Songwei Chai <songwei.chai@oss.qualcomm.com>

Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>


