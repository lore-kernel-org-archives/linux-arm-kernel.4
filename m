Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B1F1606A334
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 08:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O4afaVqp;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aeD77rZr
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	References:Message-ID:In-Reply-To:Subject:cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OxBXTR9l1gj4d6Vdmt+h81jK/XnADvbxZwUyX5pTIjU=; b=O4afaVqpTuhzc8ijCaJDLlu82k
	8YUpjyl/tq5D9O9yXbPYjIN2y8UVYDJ3s/O0H0ZK1KTOi9nKNFBa8Nmy0uBLCIHimn2OkEUJUJCoG
	g31NNJFI7OlQDK08wYVfCvkl828GXLNANcOz48nnn/HyrmatajTlvyhx5ROprV5FNFcvvgMXtj14V
	ie2WiGyYpZDhZGjPERmKU3qjhZ49hlKsC4RLjRULBZ6AWtnQrO9+JS5SnXfWaKGtNUHJ6io564wP1
	MdDPqh8vOAnE0QGF4SQHZX1dqlxcXWQ35ahJS8jqRlbxoObzTmEefxlnN0re92n/WcbferiAL/4Nb
	KybrFv0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCyr-0000000BEFt-1ark;
	Wed, 09 Dec 2026 08:24:53 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbCy7-0000000BDzG-27rH;
	Wed, 09 Dec 2026 08:24:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EDF0862065;
	Wed,  9 Dec 2026 08:24:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A45741F00A04;
	Wed,  9 Dec 2026 08:24:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796804646;
	bh=OxBXTR9l1gj4d6Vdmt+h81jK/XnADvbxZwUyX5pTIjU=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=aeD77rZrVI4lNMLRuchajo/PxzY/M0V9d+gJ/uMdVBczwIA5YBDysGtn+7eD/QSXa
	 TH0cfCYjaxw5M7WAN99m/FttTCZFya4n9lO90nv7I/e3gc8XZfUM9GztTiwQEJ517X
	 LH7RpZ1Kw/4NTxLx50zam9dWZQrpHDIKVc5K/Sue554oXaj/RUaFfeK33PPUfmeh3e
	 dnby6k8Dgwrok5YZft8i+2u6i9N/PolQr7KDfUdL9pG1lA1vZfNyi5m1S6zdPWlzcm
	 yy8RZvFF+XSxMX/bcSV9gchTrFWwmHjq1SIw/QRAg4yTV2+Z6bU+GaNUPIfUB622tv
	 zrSq0ONbL27tA==
Date: Wed, 9 Dec 2026 01:24:04 -0700 (MST)
From: Paul Walmsley <pjw@kernel.org>
To: Atish Patra <atish.patra@linux.dev>
cc: Will Deacon <will@kernel.org>, Arnaldo Carvalho de Melo <acme@kernel.org>, 
    Anup Patel <anup@brainfault.org>, Ian Rogers <irogers@google.com>, 
    Rob Herring <robh@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
    Mark Rutland <mark.rutland@arm.com>, Jiri Olsa <jolsa@kernel.org>, 
    Krzysztof Kozlowski <krzk+dt@kernel.org>, 
    James Clark <james.clark@linaro.org>, Namhyung Kim <namhyung@kernel.org>, 
    linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
    Conor Dooley <conor@kernel.org>, linux-kernel@vger.kernel.org, 
    linux-perf-users@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v9 19/20] tools/perf: Support event code for arch standard
 events
In-Reply-To: <20260807-counter_delegation-v9-19-58658104e487@meta.com>
Message-ID: <8cf2b647-b57a-60fd-c0c6-7fcccc3bcc60@kernel.org>
References: <20260807-counter_delegation-v9-0-58658104e487@meta.com> <20260807-counter_delegation-v9-19-58658104e487@meta.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 7 Aug 2026, Atish Patra wrote:

> From: Atish Patra <atishp@rivosinc.com>
> 
> RISC-V relies on the event encoding from the json file. That includes
> arch standard events. If event code is present, event is already updated
> with correct encoding. No need to update it again which results in losing
> the event encoding.
> 
> Signed-off-by: Atish Patra <atishp@rivosinc.com>
> Reviewed-by: Ian Rogers <irogers@google.com>

Thanks, queued for v7.5.


- Paul

