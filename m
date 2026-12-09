Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 790F5606A32D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:42:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nR/7iDau;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W+BvQ4tk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Date:Message-Id:Subject:References:In-Reply-To:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=4JinpXKa1xpoAJ+5CmkUI9kq7EniCvfKvV3XdLuqRTg=; b=nR/7iDaua8bxK4
	Y5XxZK9WYqj30Tx1TvwfD87wrCNq9TsNKtPy9CyU4CFA3htXBMmuBSZa0TDsEiZMQ3DPi/ekgqdfD
	7JOpkqRBXN2Rma0qRwIWoWW3IZpWTmuItIZ1uODLSVdocnp3V+dakh3fvfnAVxwfTpgTshPjicRJX
	cm2T7JX/tNXztyBwFNP6cUqZtNcZICrb0LFFhP9WU0Gls3Q5b/jNdXxiz2EbCv4zXpUHGTc6xqWgd
	eo0lEKO/BD3Z755F88OdK4eHNQlfa7fjPWyyBQ6pmC9tVArWejn4SpDAsLGTjnLjdePoog86OvMYM
	A8D30FoY6RaZunTkHokQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJnz-0000000CUGD-49rb;
	Wed, 09 Dec 2026 15:42:07 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJny-0000000CUG6-1a4F
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:42:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BC4F143691;
	Wed,  9 Dec 2026 15:42:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C6CE41F00A04;
	Wed,  9 Dec 2026 15:42:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796830925;
	bh=4JinpXKa1xpoAJ+5CmkUI9kq7EniCvfKvV3XdLuqRTg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=W+BvQ4tkKzWdng2QbL4QlgApFrTWEoNTLYfsHP+c66TtpOCvIUXwVVChks92uYhlj
	 qikdC9tqvOWzc0f7Kg0yuoOhnenvHaDarafBQrHa3U832uucwotDG7sGtRsZnYe9M/
	 aGsLvSspzkAIOhfEVOtFUr8SNlkaN3Nv41BjwEk0fvAHxGScVp6GHVTBODeZ+wAIG3
	 z4LVDUJy4byQK6N44Fv2xWEArkJfx4cMtG7Qy2FORCuHiM0vyWUsdB7ByKTa46d1xs
	 XvwYTt6FAS4n9P45wdYmefANX/lKdyyvdUw+TD5kJ7jDhR8EiTgWsonpG0REPyH2/t
	 ///skkx2HTSnQ==
From: Lee Jones <lee@kernel.org>
To: Lee Jones <lee@kernel.org>, Linus Walleij <linusw@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Ulf Hansson <ulfh@kernel.org>, mfd@lists.linux.dev, 
 linux-pm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261202-ux500-epod-regulator-removal-v3-1-9778bff59110@kernel.org>
References: <20261202-ux500-epod-regulator-removal-v3-1-9778bff59110@kernel.org>
Subject: Re: (subset) [PATCH v3] mfd/regulator: db8500-prcmu: Remove EPOD
 regulators
Message-Id: <179683092204.84586.11895971374255634255.b4-ty@b4>
Date: Wed, 09 Dec 2026 15:42:02 +0000
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailer: b4 0.17-dev-80538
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

On Wed, 02 Dec 2026 11:05:19 +0100, Linus Walleij wrote:
> Remove the obsolete DB8500 PRCMU regulator drivers.
> 
> Drop the regulator build hooks and the db8500-prcmu-regulators MFD
> cell now that EPODs are power domains.

Applied, thanks!

[1/1] mfd/regulator: db8500-prcmu: Remove EPOD regulators
      commit: cd78a5e6eac2b5aa356f67aa7a24bbad41ec44cb

--
Lee Jones [李琼斯]


