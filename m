Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2CE7606A688
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 17:34:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sSzn03pD;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oJjAlSqb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Age4nQoxUEIyyVN75VHw9RdRznUoFfSLiqby24vDUDs=; b=sSzn03pDrwziG/
	5NC+1LitrBAuMFMeHuqBKKSSTyCWETqxQAmypH3z38kwVPr/rTdBS0npPyQDFtiSdsfU8XnxaK9Ht
	EsJUPsutwkfwzvakuwDilMSHyzSvMFRrooFP/hrFk5/f5A4VBM4gsWLLJ0AKr+AvBAGGZHf+hy6pW
	mPtW/Y7N+dOYhIDxSZaHN2Bl5BXKWYqUEGBm+LBs/ewMi+kxj1tJ4sehuGsMn0VNMXT6df5Khvwwx
	0GTYDoY20vS0yYbOL4gT8Bh7NEkODsPKPSXACVjcDG5NkTJ277S+yqw6mP5qYaOer+dkgacQN+51u
	K2PBOoLtmIfAxOOn1OBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLYA-0000000CrVN-48Ol;
	Wed, 09 Dec 2026 17:33:54 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbLY9-0000000CrUS-2pww;
	Wed, 09 Dec 2026 17:33:53 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6EC7542AD4;
	Wed,  9 Dec 2026 17:33:53 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 787061F00936;
	Wed,  9 Dec 2026 17:33:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796837633;
	bh=Age4nQoxUEIyyVN75VHw9RdRznUoFfSLiqby24vDUDs=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=oJjAlSqb9go4h6PTSKcNVzf8/M0/xpprEA0CSt5QdfyEbBVBLJhBfSWjF+zsMBRNv
	 dY5Y9VxbjKZuTgsrP2rewNfbFXnN6Icq7BqgNh0teDM6s7gu2qNiez+tm6p4kglPPs
	 AHu2XcvwunlDm1VrNLSPw0HAJ/jc+cINMNm9jm/G7yyl3GLpmxrtI3kwbOa771R3hk
	 9sKQt8esC3fM8ZSH44AucZCgR3QzXPPK24mYwh1kUG3uhN13dSbEfJH/gER5lphT9h
	 Z0hpVC4Kk/53W4b0eJtnzegYfQ5IGejHxCLp7CfJOeLTqOx8GQT/W6ANTM2aE3Ksyo
	 t9d0ONo+OAEoA==
From: Manivannan Sadhasivam <mani@kernel.org>
To: lpieralisi@kernel.org, kwilczynski@kernel.org, bhelgaas@google.com, 
 heiko@sntech.de, Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: robh@kernel.org, maz@kernel.org, pgwipeout@gmail.com, 
 linux-pci@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org
In-Reply-To: <20261201-52610d65e6-pci-rockchip@mail.sdu.edu.cn>
References: <20261201-52610d65e6-pci-rockchip@mail.sdu.edu.cn>
Subject: Re: [PATCH] PCI: rockchip-dw: Fix potential stale INTx handler on
 probe failure
Message-Id: <179683762895.688010.15361759140694055216.b4-ty@b4>
Date: Wed, 09 Dec 2026 23:03:48 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Tue, 01 Dec 2026 20:29:50 +0800, Guangshuo Li wrote:
> If host initialization fails, probe cleanup releases the Rockchip
> controller but leaves the chained INTx handler and its domain
> registered. Both retain pointers to the freed controller.
> 
> Clear the chained handler and remove the unused domain before returning
> the host initialization error.
> 
> [...]

Applied, thanks!

[1/1] PCI: rockchip-dw: Fix potential stale INTx handler on probe failure
      commit: cc744aa829fa97cd9c698caf7cc6e327a7b14de9

Best regards,
-- 
மணிவண்ணன் சதாசிவம்



