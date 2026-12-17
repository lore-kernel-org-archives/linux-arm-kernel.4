Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECDAE606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 17 Dec 2026 16:40:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uCJqWNYW;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OPzhZlJY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=j5jMoqMF75rgVouyQvN4ENnYPmvFkrekSzJvdN5+TDQ=; b=uCJqWNYWeHTa2qHrvQ3V3hM8TQ
	AX9zgIFYakqU+zozBO416waDCcs/gp1fPwYHKJ1mz5bkrcd6+vdCIhQu2fb7DQvrsS5GJVgynSnTU
	bsj5+b0+0bf+q2JBSiV3tmwsFdfCOqhAtooUAMu/ZbKDc0xt9GPqXqWH1zUzXpI1Ubww7Ho3/JfKk
	AKR5QSv6dPcFMAGFarkyUThNetA9n179/fJaL1W5acBLJBwEP3Zn1CginpTaElh5nPgbdhUYTEhj4
	dp5W9e/NKinbI3gR8XNw6PqI5K0wGVkjGuGBmBWjybEXo6TvX9BWuRKMNrKPY2nhNeAqag8BGg1ZC
	QnM+n36g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEWW-0000000HPSI-1fay;
	Thu, 17 Dec 2026 16:40:08 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeEWS-0000000HPPD-489z
	for linux-arm-kernel@lists.infradead.org;
	Thu, 17 Dec 2026 16:40:05 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6F33E60CBA;
	Thu, 17 Dec 2026 16:40:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFEB91F000DB;
	Thu, 17 Dec 2026 16:39:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797525602;
	bh=j5jMoqMF75rgVouyQvN4ENnYPmvFkrekSzJvdN5+TDQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OPzhZlJYJ9cAiAf/x0N2xzaNIYjTCFcvCU7EEAVxE5UaIwiqb9Km1RgYy2FLuZIaD
	 62dkc7dHpbTqlMJmo5a0kT31dxuwEOcKv93p1KmM6uyFPpL9/cviF2kt3J3IZuibVi
	 i7TNFPUpfp+oU5+rPc6ws/oHFHOgDFfQrTv60W4nuKg2M5NAXldg6LoSBPdWAraNNO
	 22v8EGKgX/ESq97sRmCEME0PdZsqbDWpysINlFbX6uaGEbnz6g2OZl7euSJTGbkhyQ
	 jhCWqx5cnGKnjBeM7wFMSBpNkKP+7IboR6PSimK5oUIH0kCKlHupqYjLoS7DPADXzT
	 vMuzgXahrlYPA==
Date: Thu, 17 Dec 2026 16:39:55 +0000
From: Will Deacon <will@kernel.org>
To: Leo Yan <leo.yan@arm.com>
Cc: Suzuki K Poulose <suzuki.poulose@arm.com>,
	Mike Leach <mike.leach@arm.com>,
	James Clark <james.clark@linaro.org>,
	Alexander Shishkin <alexander.shishkin@linux.intel.com>,
	Anshuman Khandual <anshuman.khandual@arm.com>,
	Tamas Petz <tamas.petz@arm.com>,
	Tamas Zsoldos <tamas.zsoldos@arm.com>,
	Suyash Mahar <smahar@meta.com>, Amir Ayupov <aaupov@fb.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	coresight@lists.linaro.org
Subject: Re: [PATCH v3 01/20] arm64/sysreg: Define TRBSR_EL1.EC event classes
Message-ID: <ayQQW1ndGqe9qd2G@willie-the-truck>
References: <20261217-trbe_enable_disable_irq_handle_refactor-v3-0-5dd125dcbc15@arm.com>
 <20261217-trbe_enable_disable_irq_handle_refactor-v3-1-5dd125dcbc15@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217-trbe_enable_disable_irq_handle_refactor-v3-1-5dd125dcbc15@arm.com>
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
X-Spam-Status: No, score=-22.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 04:02:40PM +0000, Leo Yan wrote:
> TRBSR_EL1.EC identifies the cause of a trace buffer management event,
> but the sysreg description does not name its architected values. Define
> the five encodings as an unsigned enum so TRBE status handling can
> refer to each cause by name.
> 
> The values cover other events, Granule Protection Check faults,
> implementation-defined events, and stage 1 and stage 2 Data Aborts on
> writes to the trace buffer, as specified by Arm ARM (ARM DDI 0487 M.c).
> 
> Signed-off-by: Leo Yan <leo.yan@arm.com>
> Reviewed-by: James Clark <james.clark@linaro.org>
> Reviewed-by: Suzuki K Poulose <suzuki.poulose@arm.com>
> [will: Added BSC codes for other buffer mgmt events as well]
> Signed-off-by: Will Deacon <will@kernel.org>
> ---
>  arch/arm64/include/asm/sysreg.h | 7 +++++++
>  arch/arm64/tools/sysreg         | 8 +++++++-
>  2 files changed, 14 insertions(+), 1 deletion(-)

This is already queued in the arm64 tree, so please don't send another
copy:

https://git.kernel.org/pub/scm/linux/kernel/git/arm64/linux.git/commit/?h=for-next/sysregs&id=9d3009259f0aa0fe2179f5e09c9c6fc5e4560a0d

Will

