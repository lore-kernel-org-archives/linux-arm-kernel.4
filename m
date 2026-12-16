Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB3D606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 12:27:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GQd+3pz9;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=PfBARRap
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:
	Content-Transfer-Encoding:Content-Type:MIME-Version:References:Message-ID:
	Subject:To:From:Date:Reply-To:Cc:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=khh1XN3+YjtU/6fcf7K+yhLEbfKu4Q4PL56g5Earmg8=; b=GQd+3pz9y3Qh6Csfs4xnH9RFDk
	HHi7UEjy9Zbb6M3/ODMlpblhM396iiedRW9H2xV4dIpbNPJ4iTBfvej84Tp7Sf/Jb87RAx+LqtkPy
	HbCf90eMKg7/oOVa+L0gP1cJUzkkUMtuy8Ejkz8kvXlUUJtdCGh6kONnid26g7wc5jPuYUFYzjnfQ
	A9U0kRJb/0ay/NF1IXmT0VUDvVfdjS+lqMVe0E7c+dAJL9dSyI9bW82l/BXo/W3UVFOE1R7A5kF0t
	xNCH8zDD7RW6V/GKr0ZFp1umUQTSvHBkCXnPdJPamryH7GJCo5JVu7I5Z/7qmaANKYNQyZESDpZuQ
	UoIFufGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdo6X-0000000DiYH-0irY;
	Wed, 16 Dec 2026 12:27:33 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdo6T-0000000DiXF-3vcg
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 12:27:31 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 361AA143D;
	Wed, 16 Dec 2026 04:27:26 -0800 (PST)
Received: from localhost (unknown [10.2.196.114])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 75B6A3F628;
	Wed, 16 Dec 2026 04:27:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797424048; bh=vN2+TlSA6Or1nKB6wIaPuJuu2jhDkMl+1CXL7GPTWdY=;
	h=Date:From:To:Subject:References:In-Reply-To:From;
	b=PfBARRapw/hJKgnqYfFmjA21QGeDFxlFESKlN3qztDuadFl67moRSUjWq+lG0nhpc
	 UJTH3BKEjKm1lIxlq9Dl/OqIPgbgH8Me0WMtqALtmO4hfGoASnVS2NhaFFceWuvcKc
	 XjaLriA6iH8WkFKFtBGbrliJ/ZTn9QrVi71OtYuQ=
Date: Wed, 16 Dec 2026 12:27:26 +0000
From: Leo Yan <leo.yan@arm.com>
To: Suzuki K Poulose <suzuki.poulose@arm.com>,
	Mike Leach <mike.leach@arm.com>,
	James Clark <james.clark@linaro.org>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Tamas Petz <tamas.petz@arm.com>,
	Tamas Zsoldos <tamas.zsoldos@arm.com>,
	Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	coresight@lists.linaro.org
Subject: Re: [PATCH v2 22/23] coresight: trbe: Restart trace source for
 stopped buffers
Message-ID: <20261216122726.GK7232@e132581.arm.com>
References: <20261016-trbe_enable_disable_irq_handle_refactor-v2-0-3f57cf3199b1@arm.com>
 <20261016-trbe_enable_disable_irq_handle_refactor-v2-22-3f57cf3199b1@arm.com>
 <257ac5b4-f996-45d6-8d7b-3fbc989c1e86@arm.com>
 <20261201125208.GR861809@e132581.arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261201125208.GR861809@e132581.arm.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_042730_021324_5898DF50 
X-CRM114-Status: GOOD (  11.06  )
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
X-Spam-Status: No, score=-7.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> On Tue, Dec 01, 2026 at 12:14:44PM +0000, Suzuki K Poulose wrote:

> > I would rather do it properly with the etmv4 driver code refactoring.
> 
> Sure, I'll look into refactoring the core and driver for a cleaner
> solution.

Just a heads-up: I’ll leave this patch and the next one (patch 23)
out of the series.

The idea is to reuse coresight_pause_source() and
coresight_resume_source(), but that requires broader refactoring to fix
a race between the TRBE interrupt handler and AUX operations in NMI.
I’ll combine these two patches with the serialisation patches from [1]
and send them as a separate series for review.

Thanks,
Leo

[1] https://lore.kernel.org/linux-arm-kernel/20260915-arm_cs_support_aux_sample-v1-12-35cf6f297d20@arm.com/

