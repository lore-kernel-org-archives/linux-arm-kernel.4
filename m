Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A7B7606A334
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 20:37:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ROTCbeSf;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OKNHvyuy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=P6mRB4sqM+ElEkupLtfILykxFa07JsKVpJdYhp54Au0=; b=ROTCbeSfthsOlW
	8KezHnJc9stvm4pxPe5afWnfza1ZOgcR+QcjGx7nnX7uaU1MA8G3E+0VvdKgHHG452qstEN8+h42h
	Hf80QSnci+iTHaiQrOQ1cZfdaqCx8LeS4EcrCBX8b1FUp+0ocOv3cE9ttoLexAzERF8zY4biHxrL3
	BB78vq9R8bDE5Sfk8egDLOG/krvnpDVPrEFReSYFBUpOn1lg4E3PAfilPMHdBYz5CCSZm5CsXGisL
	4zcI5C3ddX7zM43rQTbm2/sIx6RgH8wtfIpjmTIpkXEMdCvnNfE9lF6Vf4A76aechEZ57aQmf8QEO
	a7Lwk9asU16ETHeylUmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCnq-00000008re8-34hw;
	Mon, 14 Dec 2026 20:37:46 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdCno-00000008rdW-0f1G
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 20:37:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id D5919447FC;
	Mon, 14 Dec 2026 20:37:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F2B931F01564;
	Mon, 14 Dec 2026 20:37:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280663;
	bh=P6mRB4sqM+ElEkupLtfILykxFa07JsKVpJdYhp54Au0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OKNHvyuywlAghzKtgeJzkJBVmX54mITqLBylAbjE4JSIgwKVSVLzPscDDiFuQ01Dc
	 NUxH65ExhVoP6PlwbpNIPpyrr5OzygbM+pa7PH8+L/JmjgiH+6JdY/yfr7fimPms3j
	 NuN1fbf1HUDPzynon9ViGYaZSlnQtXzTa9QMCPr/DU6qFuhyhzjKY+QQf6mk1/1LSk
	 PXmy/zav6itSNzbPVUP/meIOR/YE+JvWeylRBBHspn2KRXQgmo+r5mdg8bIIJxAu5D
	 PDwJ85bBVAHChB/6hQKj7yeIHtsRdlyfiTDZ0TVJP+TGjUDRKCKcMghuj4Nednp1gk
	 64ZhvpgcMB3kQ==
From: Will Deacon <will@kernel.org>
To: linux-arm-kernel@lists.infradead.org,
	Ada Couprie Diaz <ada.coupriediaz@arm.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Vladimir Murzin <vladimir.murzin@arm.com>,
	James Morse <james.morse@arm.com>,
	Usama Arif <usama.arif@linux.dev>,
	Marc Zyngier <maz@kernel.org>,
	Kiryl Shutsemau <kas@kernel.org>,
	Breno Leitao <leitao@debian.org>,
	Jinjie Ruan <ruanjinjie@huawei.com>,
	Doug Anderson <dianders@chromium.org>,
	Linus Walleij <linusw@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Huth <thuth@redhat.com>,
	Dawei Li <dawei.li@linux.dev>,
	mrigendrachaubey <mrigendra.chaubey@gmail.com>,
	kernel-team@meta.com,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/3] arm64: sdei: fix entry edge cases, pseudo-NMI
Date: Mon, 14 Dec 2026 20:37:23 +0000
Message-ID: <179727139403.4173063.14392148628616078193.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261123171557.140944-1-ada.coupriediaz@arm.com>
References: <20261123171557.140944-1-ada.coupriediaz@arm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-15.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 23 Nov 2026 17:15:54 +0000, Ada Couprie Diaz wrote:
> This v3 has a few small fixes and commit message clarifications.
> More details in the [v1] cover.
> 
> As discussed in [0], SDEI entry has a number of remaining issues.
> This small series aims to fix the biggest potential issues :
>  - Patch 1 : with KVM in VHE, VBAR_EL1 might not be correct
>  - Patch 2 : PMR was not handled at all when using pseudo-NMI
>  - Patch 3 : very early SDEI interrupt on non-boot hotplugged CPU
>      might end up with `current == NULL`
> 
> [...]

Applied to arm64 (for-next/stragglers), thanks!

[1/3] arm64: entry: sdei: always set VBAR_EL1 on SDEI entry
      https://git.kernel.org/arm64/c/39bc9df3c4b0
[2/3] arm64: entry: sdei: save and restore PMR for pseudo-NMI
      https://git.kernel.org/arm64/c/716a75ccc04f
[3/3] arm64: head: set __entry_task along with task setup
      https://git.kernel.org/arm64/c/107c0fa2e3e2

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

