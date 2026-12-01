Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFA22606A330
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  1 Dec 2026 12:15:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nl0njqFi;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=urPOwkuu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:In-Reply-To:From:References:Cc:To:Subject:MIME-Version:Date:
	Message-ID:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=rs3hsrpfWkSmb32oSFj6p28KjcKHRiA7Vw2TjNAB4dI=; b=nl0njqFi7JN4oU
	kGbLAyYreihPL0vSQOmQapLPpGxwpslY2G9wfwn3OtDrj1PFilQHmbIjobqJpjgnp35WIBO5vAfLm
	eQ3mYII4QP741Tmedxpm6oncW8ZA2V8SBBXo5qi7A2dcFMd33oQi5RFBl8sOZGCQYKALAq5b2FqQp
	jgIXPtijIreoPpJUqX1zGKJAG4eki13D30Wjjx+w/Hziw67LiyY99JueSDTBxMunHDZlcLcIOnHui
	0hKHp1Kf/BfN5FSQ2/DKIx2khR+wYgNI5X+IAtaMnDTawB5rnnyjZybyU8QeI4/o5vhtaYs0ORJD9
	JvsT5Ld/SsSSy+fkYMtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMl5-00000007jYj-255g;
	Tue, 01 Dec 2026 12:14:55 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYMkz-00000007jXQ-0rvV
	for linux-arm-kernel@lists.infradead.org;
	Tue, 01 Dec 2026 12:14:54 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B701C1477;
	Tue,  1 Dec 2026 04:14:44 -0800 (PST)
Received: from [10.2.197.99] (ewhatever.cambridge.arm.com [10.2.197.99])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 0A21C3F86F;
	Tue,  1 Dec 2026 04:14:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796127287; bh=VftzzO7pZ7QVqUAU0aMkfUz+7GTceXTfYSTwOlVB6Ss=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=urPOwkuuvfUK4aDqTaJ4HCCgdC0DRtODhXMeUd2cs7gdHHnHpgxZHpmFeIEerZDWQ
	 tyPl8e4y1AkGiTAOdeZwOG9dV/kdO7Uq+BMMsUIuVKVpmCK3c8mCK9rRhQm+gFwbYl
	 zvOg+kMF960yZCCZk7yr0zdxT/S6L07t9sYBaXJo=
Message-ID: <257ac5b4-f996-45d6-8d7b-3fbc989c1e86@arm.com>
Date: Tue, 1 Dec 2026 12:14:44 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 22/23] coresight: trbe: Restart trace source for
 stopped buffers
To: Leo Yan <leo.yan@arm.com>, Mike Leach <mike.leach@arm.com>,
 James Clark <james.clark@linaro.org>,
 Alexander Shishkin <alexander.shishkin@linux.intel.com>,
 Anshuman Khandual <anshuman.khandual@arm.com>,
 Tamas Petz <tamas.petz@arm.com>, Tamas Zsoldos <tamas.zsoldos@arm.com>,
 Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 coresight@lists.linaro.org
References: <20261016-trbe_enable_disable_irq_handle_refactor-v2-0-3f57cf3199b1@arm.com>
 <20261016-trbe_enable_disable_irq_handle_refactor-v2-22-3f57cf3199b1@arm.com>
Content-Language: en-US
From: Suzuki K Poulose <suzuki.poulose@arm.com>
In-Reply-To: <20261016-trbe_enable_disable_irq_handle_refactor-v2-22-3f57cf3199b1@arm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_041453_102004_7860BDBC 
X-CRM114-Status: GOOD (  11.14  )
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 16/10/2026 17:55, Leo Yan wrote:
> When TRBSR reports a stopped buffer, the IRQ handler closes the current
> AUX buffer and programs TRBE for the next run. This creates a trace
> discontinuity. User tool has to reset the decoder when moving to the
> next AUX data block, which can reduce decoded trace coverage.
> 
> Stop and restart the trace source around TRBE reprogramming for stopped
> buffers. This emits ASYNC packets, allowing the decoder to recognize
> discontinuity without a full reset.
> 
> This duplicates part of the trace source enable/disable code in the
> ETMv4 driver. Reusing that code would require splitting the ETMv4
> callbacks into finer-grained helpers that TRBE can call, which would
> make the change much larger. Keep the TRBE change self-contained for
> now.

This is risky. There are implementations of ETE that use MMIO access
and this will break such systems. I would rather do it properly with
the etmv4 driver code refactoring.

Suzuki


