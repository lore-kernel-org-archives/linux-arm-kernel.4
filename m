Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D399A606A32E
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 11:20:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QOHxcVWr;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TTeGxBF3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=109W+hnh/K+Uc+v3plvvRl1NxRgQZHRETkP3C7sRNnc=; b=QOHxcVWrljHZPW
	FIXiKX63lpuhImjRGeAH3ldJKi2ttpTNEVUaazHiDjT5NKXo2ix1ljkCEmnUUF5asKbAM1NdG+Xa8
	G3mV2hb/fAJHFCxBz4PawooQL3n64Mj8wCH+LImPkSBxqCZVcXUW28xSfwBruzX6C2CkUwy08BGpF
	g6X9+eYcQ/Mlxe8IG5w9e2fM7n/sd+GhLWMgKTtUtXYbzptfIrFT+wqYMyO7OZSilEHaI770W5WjC
	hoCZGaSfhaKMBcUGYycbJlMZIFg5XL9FJYsWInDTsljxJjI5oJP9UXr0K3I1hM18g4+z36Ilt8CXL
	YPq9pbYT3HAuYQOsSVEg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeW0j-0000000289x-1BiN;
	Fri, 18 Dec 2026 11:20:29 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeVkz-000000026m3-1NdB
	for linux-arm-kernel@lists.infradead.org;
	Fri, 18 Dec 2026 11:04:15 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D98A34066D;
	Fri, 18 Dec 2026 11:04:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 956351F000D9;
	Fri, 18 Dec 2026 11:04:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797591852;
	bh=109W+hnh/K+Uc+v3plvvRl1NxRgQZHRETkP3C7sRNnc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=TTeGxBF3Tl/Q1ZtcQapRYxAxn/IfqucuWsxAX311AhrisXGRqlI9KeYJ6ZGfUdmVA
	 Y6gmI56SxAYLrT9RcPt2V/DA58efDAMQGyTUpCAT7L1ZrAp1NOHgUU0PpfZSzKF6qd
	 bSp3NU6ec/zlXgthjl0CweHQrZCZDM9GSip6NnWyZrzS8bfn9PGPE9xNbxpndZNX9E
	 36LyGPMibnkxA2zaVpNVi80Auwjui1rJKIiAyq6AokZ8TJDLpckQOli6JGJ4znOnXC
	 XSkW293zpX3xltuG3Gf0MIRdwhK8mlqiD7WQyd3OdE503loGq+BkaquayLtDqyLu/X
	 HimamLzCUALvQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v4 5/9] dma-mapping: Introduce lendable-dma-pool
From: Sumit Garg <sumit.garg@kernel.org>
To: Vincent Donnefort <vdonnefort@google.com>
Cc: catalin.marinas@arm.com, will@kernel.org, rppt@kernel.org, 
 akpm@linux-foundation.org, m.szyprowski@samsung.com, jenswi@kernel.org, 
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 mark.rutland@arm.com, robin.murphy@arm.com, ryan.roberts@arm.com, 
 sumit.garg@kernel.org, sudeep.holla@kernel.org, ardb@kernel.org, 
 thierry.reding@kernel.org, david@kernel.org, danielmentz@google.com, 
 linux-arm-kernel@lists.infradead.org, linux-mm@kvack.org, 
 iommu@lists.linux.dev, op-tee@lists.trustedfirmware.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261210175209.224169-6-vdonnefort@google.com>
References: <20261210175209.224169-1-vdonnefort@google.com>
 <20261210175209.224169-6-vdonnefort@google.com>
Date: Fri, 18 Dec 2026 16:33:54 +0530
Message-Id: <179759183488.13118.5897968737301215369.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=901; i=sumit.garg@kernel.org;
 h=from:subject:message-id; bh=4eJJtElWIAMRkN49ncJRlwtKMemcfJqA3PhLvLaQuFI=;
 b=owGbwMvMwCV2RWpxpe9rmzmMp9WSGLJVheXOnFEVjj638kiBbsrGAgm2X4cZzTuFAlPF7M1eX
 y8/tJ67o5SFQYyLQVZMkSX167dp24T+1YZaneCBmcPKBDKEgYtTACZiMIPhn1GFW7XYwgcWk/2X
 Ji3QmHwzb4ZVlSrvuu0vVh4+u2JvZwHD//z32QqJzT+d56wwnrzw3otFf9/1PauaeHd59YHTh1Y
 +EGQBAA==
X-Developer-Key: i=sumit.garg@kernel.org; a=openpgp;
 fpr=65F5F696B612FE7D553AC80CD41AA3794DEB3C9C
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
X-Spam-Status: No, score=-15.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> On arm64, when memory is lent to secure world (e.g. via Arm FF-A), fatal
> CPU speculative reads can still occur while it retains a cacheable
> direct mapping. Introduce the "lendable-dma-pool" reserved-memory CMA
> pool to force PTE-level mappings with MEMBLOCK_PTEMAP in a specific
> region instead of having to split the entire direct map to PTE-level.
> 
> Devices may use the pool via "memory-region" or "linux,cma-default":
> 
>   reserved-memory {
>       #address-cells = <0x2>;
>       #size-cells = <0x2>;
>       ranges;
> 
>       linux,cma {
>           compatible = "lendable-dma-pool";
>           reusable;
>           linux,cma-default;
>           size = <0x0 0x4000000>;
>       };
>   };
> 
> Signed-off-by: Vincent Donnefort <vdonnefort@google.com>

Acked-by: Sumit Garg <sumit.garg@oss.qualcomm.com>

-Sumit

-- 
Sumit Garg <sumit.garg@kernel.org>

