Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD8F4606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 14:29:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RadSmTH+;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LE0FfSjI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=5097Wj2bmvCTmWaf0BEiAcCoBvIBgiKg29iNvvsMNW8=; b=RadSmTH+MTz80G
	Xh/1GBgxiEYNEBA+npPL3SG0ppnbpMm/zMYW18dhuT9tDccgUYilBS4x/c9S+fyazGjm1QgS2+PJB
	OmzZmr/rGPh0DMeCqKG7QjXZEmAfyh1rUJ5yV2KdNSLJv7jOHY3C75Yq77SJfSwiNRdmPIx2VorS1
	DfSmoPHQGVGHxnDb+US9jzzofu+SjMBgDPQfU/C6Zyqb7ux5t5he5qwwri/o5f/sMfkuSvPsFEueg
	lxGbH7fZf2bWSrFEDc95by1r6V9i/y0SphcInbLcyf+qfnMrvcw/9K6W4H+exvmLVTsy6SmYfav/p
	rja7Qk598Igk1nkHDxJw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawCF-00000009EWH-3I6N;
	Tue, 08 Dec 2026 14:29:35 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xawC8-00000009EUu-06a5
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 14:29:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 3291C42A2F;
	Tue,  8 Dec 2026 14:29:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13DF71F0092B;
	Tue,  8 Dec 2026 14:29:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796740167;
	bh=5097Wj2bmvCTmWaf0BEiAcCoBvIBgiKg29iNvvsMNW8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LE0FfSjIYKuB8eQENMfcuHXHO/mLlh3TFERbP9lEVz2oX0yI8oCBvfFhKxCy/pxES
	 gZG+vP/fhIEObTso6joDYlAHi9x+gEWSTWuVcd8DjeB2wqMCARMn3a8tVPKo1T2VSY
	 QReVA1o6YAiP9haA7N642dpfUNmXmgihjEbWXXsb8ctgX0AGO1HXEXtSK7776DvwBD
	 Mps044ditoorVHgefh+68Qhv/odkk56OxTjiCLWXeV/Rq6HPxGB0hg07Hr6e2drI2q
	 mQliEy0vbr92CtxN8Z9w62IhdZoSiFM/MlWbIGxdUtkkRzg1kVp+htoCcRDC4447Fj
	 fAcsyF6iZM2rQ==
Received: from sofa.misterjones.org ([185.219.108.64] helo=valley-girl.lan)
	by disco-boy.misterjones.org with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.98.2)
	(envelope-from <maz@kernel.org>)
	id 1xawC5-00000008g0T-0osI;
	Tue, 08 Dec 2026 14:29:25 +0000
From: Marc Zyngier <maz@kernel.org>
To: Oliver Upton <oupton@kernel.org>,
	Fuad Tabba <fuad.tabba@linux.dev>,
	Joey Gouly <joey.gouly@arm.com>,
	Steffen Eiden <seiden@linux.ibm.com>,
	Suzuki K Poulose <suzuki.poulose@arm.com>,
	Zenghui Yu <yuzenghui@huawei.com>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Mark Rutland <mark.rutland@arm.com>,
	Kajetan Puchalski <kajetan.puchalski@arm.com>
Cc: linux-arm-kernel@lists.infradead.org,
	kvmarm@lists.linux.dev
Subject: Re: [PATCH] KVM: arm64: Mark HACR_EL2 as non-VNCR
Date: Tue,  8 Dec 2026 14:29:21 +0000
Message-ID: <179674015578.1783272.15962633624785701686.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261208141227.696880-2-kajetan.puchalski@arm.com>
References: <20261208141227.696880-2-kajetan.puchalski@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-SA-Exim-Connect-IP: 185.219.108.64
X-SA-Exim-Rcpt-To: oupton@kernel.org, fuad.tabba@linux.dev, joey.gouly@arm.com, seiden@linux.ibm.com, suzuki.poulose@arm.com, yuzenghui@huawei.com, catalin.marinas@arm.com, will@kernel.org, mark.rutland@arm.com, kajetan.puchalski@arm.com, linux-arm-kernel@lists.infradead.org, kvmarm@lists.linux.dev
X-SA-Exim-Mail-From: maz@kernel.org
X-SA-Exim-Scanned: No (on disco-boy.misterjones.org); SAEximRunCond expanded to false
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 08 Dec 2026 14:12:27 +0000, Kajetan Puchalski wrote:
> HACR_EL2 is marked as a VNCR register, despite it not having a VNCR slot
> and already having a non-VNCR storage slot allocated to it.
> This results in the "bad_vncr_trap" path being hit on access.
> 
> Fix the register classification by marking it as access_rw.
> 
> 
> [...]

Applied to fixes, thanks!

[1/1] KVM: arm64: Mark HACR_EL2 as non-VNCR
      commit: c7491363a8affd7bcf7db963b14e4f040f8e1511

Cheers,

	M.
-- 
Without deviation from the norm, progress is not possible.



