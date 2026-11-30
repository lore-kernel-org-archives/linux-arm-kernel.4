Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D5DB606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 30 Nov 2026 18:22:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Xg2quyAl;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FxHZszDl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=2leZhbKUSaWKsjsDrzELV5ryhe140BzqNF3vMDx9Ojc=; b=Xg2quyAl2oFMEu
	+LqEg4z/m7M5UMOUrN5Jrg0c6b0zcYCdn0yBjXBgBXu9oeQNBdyBI7ABilT1i3Wvxj/Uke1vzoCHI
	19iD7sfmuhgkxn0r+XME9LN6WtJsMhO42U11xEJ9uUkx8dsF6tkEFiy8LMXdGTFPMd/5e/mJknsn8
	0Ouoy1vLPm+dUJKhIGj+wdnFMzDB6i6ZZGuwvOV8Wibq0lOKSJDtmpaI+rQETdsyNFpBpJ73sATKJ
	0QNjcNctKb/YxBYhJN4ccFndWde9Hx9RvPr/KKuW7AIdPW6+Rp4KLXxcyxj9v6JFycGUXNKz/jEF9
	m5XbFoBgyEJiOx5ev8NQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5G4-00000005TYS-1hjr;
	Mon, 30 Nov 2026 17:33:44 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY5G3-00000005TYG-0wrI
	for linux-arm-kernel@lists.infradead.org;
	Mon, 30 Nov 2026 17:33:43 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BF4C04020D;
	Mon, 30 Nov 2026 17:33:42 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7B28E1F00898;
	Mon, 30 Nov 2026 17:33:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796060022;
	bh=2leZhbKUSaWKsjsDrzELV5ryhe140BzqNF3vMDx9Ojc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=FxHZszDlX+3owvEIHzG4Gngu8g3+qq7nyC0Kl8A7sRMJbAxaZyDzq3u/YRIj6GcAs
	 frd/59fGFQdQwaeGaUr+jDGwKvu7SWQrBYGhlpHhLUsOj7dKN1qN0cHqevyxhaBaXX
	 YLTLAzQidRQf1SiU+FcVvc0VW2A8rAExNzr2rG/BkWCkrOqr1e1buj8ml4TVvfAnCR
	 QO5gPOwq1ZBL4tdg14l8g91QYgVYJT0SCMaJRyBAa1Ev2J9xS+TEzjn9KIDcQAaq2v
	 xM1kZeGO6pqpzRQMX278CN6PPt/lcjrLrC74aifBWb4pnY9JT5EsDdRPmT7oK9H/+5
	 LfB9RMyOAT+TQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] clk: milbeaut: Register M10V clocks on the early
 controller mapping
From: Brian Masney <masneyb@kernel.org>
To: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, 
 sugaya.taichi@socionext.com, orito.takao@socionext.com, 
 linux-clk@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Brian Masney <masneyb@kernel.org>
In-Reply-To: <20261130-7242f82796-u11-0@mail.sdu.edu.cn>
References: <20261130-7242f82796-u11-0@mail.sdu.edu.cn>
Date: Mon, 30 Nov 2026 12:33:36 -0500
Message-Id: <179606001666.299249.14045295795337339199.b4-review@b4>
X-Mailer: b4 0.17-dev-d2b70
X-Developer-Signature: v=1; a=openpgp-sha256; l=970; i=masneyb@kernel.org;
 s=20250903; h=from:subject:message-id;
 bh=Y1gliIdQEgLecafak7xywpQ26Z1xf2BDuXUzfCKWU7M=;
 b=owGbwMvMwCW2/dJd9di6A+2Mp9WSGLJ5NxeK9BnHek75dONDot3v4P6YyCvCN78HHNizfYNdX
 s1UzqclHaUsDGJcDLJiiixLco0KIlJX2d67o8kCM4eVCWQIAxenAEwkPY3hf7z4Of38i0s95kTf
 rgwJNeScZL+q21GyN/3inQKNb+xMEYwM/UuuheTbqVydohpzMlfq/+qDBc8Ozz2b8L506ZSmXUk
 OXAA=
X-Developer-Key: i=masneyb@kernel.org; a=openpgp;
 fpr=A46D32705865AA3DDEDC2904B7D2DD275D7EC087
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> The M10V muxes and dividers use a platform-managed mapping, but are
> published on the permanent timer clock provider. Unbinding the platform
> driver unmaps registers that the clock operations still access.
> 
> Register all clocks from the existing early controller initializer. They
> use the same register block and only require the parent clock name. The
> provider and the mapping then share the lifetime of the timer clock.
> 
> This issue was found by our static analysis tool under development.
> 
> Fixes: 6a6ba5b55a72 ("clock: milbeaut: Add Milbeaut M10V clock controller")
> Signed-off-by: Guangshuo Li <liguangshuo@mail.sdu.edu.cn>

I think this is another case where "suppress_bind_attrs = true" can be
used since this is a builtin_platform_driver. We are trying to keep most
clock drivers as platform drivers, with the exception of the few clocks
that are needed for the system timer.

Brian

-- 
Brian Masney <masneyb@kernel.org>

