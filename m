Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A4D7606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 14:46:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MixKBjzn;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=L20Bz4IN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=zwKciyIl60vlEG/ZvFSB6yE/pVJubGI6SrXdU+PHq6w=; b=MixKBjzneHNhWB
	oEPpCfC7tVMJIZkY+9m54p/bEbXlZ3PHAapLg/SrS/u5kXUR0nuuSU8JHoOlt45higxfqC0qZv8zS
	6CpaKw8iQjYdPBu4g8h9Bnu7BMbXmeAyfCWqYkBf5azd2hRRjfWMopLoDXZIJpas3NXvVCAvkOEs/
	+z2q7RCGBVFlrYMENPPj1u/zpRMoetXYIBuHxcXKBUK5IUhnpIvbklHmAlSg/QadtV8j4MiNUqQz6
	DbDk7ygZIhZNjw81WZzZkKYKhkjgPSlB0U9WilczOIIXINFIRUItSxcDfqNDH5zxxmeyqW2kttO3A
	aqtPJ8FgQaygjkPjea3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIvc-0000000CKvM-07pI;
	Wed, 09 Dec 2026 14:45:56 +0000
Received: from gloria.sntech.de ([185.11.138.130])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIvZ-0000000CKul-3F4K;
	Wed, 09 Dec 2026 14:45:54 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Transfer-Encoding:Content-Type:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=zwKciyIl60vlEG/ZvFSB6yE/pVJubGI6SrXdU+PHq6w=; b=L20Bz4INnK2rBBD2vOlLg8Op8M
	77V/WbffTHsXH+B3PM5dHNuZAQRcZfajm5Jihq1WHBBKVbRRd8Hss7/HoA3M1fq/2tcWoncPrAWcE
	R4UA3ilDzy1DRwxrq4kHSsVO/78zFbQn3yFBdGNje1jxKxAU64LEBA7zkwOVNIqzytaWR3ESeiCna
	fSq82Irrhyxb1In+ecg8TVFEhAuFnupyZdKdNBYjHsEvzukxreefLGRJIJZCiEPd74/DsNWqq8OdI
	R27qD4rYjuxpEyJpIdq1EhZ1sgsQS7E5eECmP/lgLMlQwQCKoLl6t3AsrD+Y8AWuclb6f/qWR9VOb
	9CDXyFkg==;
From: Heiko Stuebner <heiko@sntech.de>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Heiko Stuebner <heiko@sntech.de>,
	Fabio Estevam <festevam@nabladev.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org
Subject: Re: [PATCH] ARM: dts: rockchip: rv1103b: Add the virtual and hypervisor timer interrupts
Date: Wed,  9 Dec 2026 15:45:34 +0100
Message-ID: <179682753141.2610312.9688638368435577315.b4-ty@b4>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208171510.1282508-1-weihong.guan@gmail.com>
References: <20261208171510.1282508-1-weihong.guan@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_064553_830258_AB3D6E5C 
X-CRM114-Status: GOOD (  10.21  )
X-Spam-Score: -2.1 (--)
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


On Tue, 08 Dec 2026 17:15:10 +0000, Weihong Guan wrote:
> The arch timer node lists only the secure and non-secure physical timer
> interrupts. Without the virtual one, a 32-bit kernel that isn't in hyp
> mode falls back to the secure physical timer, so its clocksource reads
> CNTPCT while the vDSO reads CNTVCT. The boot firmware leaves CNTVOFF
> nonzero: on an RV1106B EVB2, user space's clock ran 110.46 s ahead of
> the kernel's, and came back 110 s off each time ntpd stepped the
> kernel's clock.
> 
> [...]

Applied, thanks!

[1/1] ARM: dts: rockchip: rv1103b: Add the virtual and hypervisor timer interrupts
      commit: 743ba54aef42bc937f304ec421e0dc8dd3368385

Best regards,
-- 
Heiko Stuebner <heiko@sntech.de>

