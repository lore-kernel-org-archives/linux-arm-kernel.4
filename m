Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7668606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 23 Dec 2026 10:25:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LoBcEexk;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cjeWdL1R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Message-Id:Date:References:
	In-Reply-To:Cc:To:From:Subject:Content-Transfer-Encoding:Content-Type:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=qNeErinMdgBlnl6iVZC4TRPM8hwd9Un8nvTpSKTS68g=; b=LoBcEexkTDIa76
	5W8Mb9MAvBFjeuHIJYmnpnDJ6I/c4FWERdM1/LW3SXLfLp54nHgnal8ee1r9B9kib+FhdfjRlyz7q
	uJ5Vxr+lqxZe3leWf3RGAk8a00RzFW2JHSXSPZuOoXORG88ho5Hx0wUOhvYbbCFFPpiMjQJrIvGJh
	cya2ZeLGaUBvTozRXInHNAjeFCJx87vMKw3AOf87NTh0sKcneuv/RxTnI/jsRqnSx37t5E2KYh0dr
	+GbcZo9x2p9ulalDZTOgNJtj3JY5phhW5E9fPVwceWBCECOEZpXVwlv3DRwBsxq1BNesG9mh891ok
	6JwyuDnH5PQRhQcq21Zg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJXQ-0000000Cy0x-054f;
	Wed, 23 Dec 2026 10:25:40 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJXO-0000000Cy0p-1itI
	for linux-arm-kernel@lists.infradead.org;
	Wed, 23 Dec 2026 10:25:38 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8C7A7605DD;
	Wed, 23 Dec 2026 10:25:37 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 922B11F000D9;
	Wed, 23 Dec 2026 10:25:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798021537;
	bh=qNeErinMdgBlnl6iVZC4TRPM8hwd9Un8nvTpSKTS68g=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=cjeWdL1R3p3n5H3QEjVOysD8FdZuk88Dw/WLKfkb6aVYqE8A3z48HdJ+VxuMqBtvG
	 uaz7fQolrfv8PSUAr8chU4+rz9ZM3wSy9MF5P61aHyeOlQZDfnesC5xTI3ex19iSUt
	 mqsY3NZbo+0LrmBtt4F85h0f9MhY/GJv6nsOHckiVmMCeMEL+Rh2+8RSmOS0X/vUAT
	 GQUvcnhJvJK6CqSPMJFxnm0MfCdCytvrCJL9G0ZziVtG5HiEcMqwYqQA9SBpi5L/0y
	 u8ta3wVKq9phYEudMoLThFr+cub6YYALC/EWHnA9QSjWYwRvVLevXkLlz+I1IxU8wv
	 ZuEgAXbsKdjuQ==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5 02/22] objtool/klp: Fix abs_and_addressable test for
 arm64
From: Miroslav Benes <mbenes@kernel.org>
To: Josh Poimboeuf <jpoimboe@kernel.org>
Cc: x86@kernel.org, linux-kernel@vger.kernel.org, 
 live-patching@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>, 
 Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, Mark Rutland <mark.rutland@arm.com>, 
 Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>, 
 Herbert Xu <herbert@gondor.apana.org.au>, Miroslav Benes <mbenes@suse.cz>, 
 Petr Mladek <pmladek@suse.com>, Miroslav Benes <mbenes@kernel.org>
In-Reply-To: <1f486e765fbd09fd5f4168576e909d4005945f06.1797232818.git.jpoimboe@kernel.org>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <1f486e765fbd09fd5f4168576e909d4005945f06.1797232818.git.jpoimboe@kernel.org>
Date: Wed, 23 Dec 2026 11:25:33 +0100
Message-Id: <179802153301.22970.12172754124411473422.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=468; i=mbenes@kernel.org;
 h=from:subject:message-id; bh=vcwVlo9Kej7ey28mkImOffDMrZC115bgw3dsIl4BYEc=;
 b=owEBiQF2/pANAwAIAYF9a9xEqxssAcsmYgBrK6Gdh/Ge024rvcfzoP1ZJautVBv9OLYtSePjk
 0mJiG9iN4mJAU8EAAEIADkWIQTrvUMeMZRtMCl77t2BfWvcRKsbLAUCayuhnRsUgAAAAAAEAA5t
 YW51MiwyLjUrMS4xMiwyLDIACgkQgX1r3ESrGywAdAf/Uyt8J0cYRu/6IV6aqQpgjWirVTkvPz7
 gDaPcuUrEtPc63oSu7WGGlS1uyPdSfNHtpvX9MllOfwqZqU6i55l6kg///B0TbTKHfqwmwTLXS9
 0mwJ6UIRmd7WN+/APBqxH84FTKccsXeZUfpfYdS87Z0FoHKw0/ZVfVkYkQc4effo35A3ZZWbiN+
 CKWjDk/Q9teUqBI/xyXtbVb/r2973VbB7A6rhSg2dTW/Vq2SioeMFDAtoEU5flm7Lfx3D5vnZoi
 NrSEV5JisoK176KDJDQ/XzWnfTFKnaErifPL1GlNI++UE5qCZg1v4brGS79ff5WtlCCgXSjvzMk
 k1tP8x7BCxA==
X-Developer-Key: i=mbenes@kernel.org; a=openpgp;
 fpr=91BB0699882EF39D46654BB3FF98A38DA80834DA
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
X-Spam-Status: No, score=-15.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, 13 Dec 2026 23:27:54 -0800, Josh Poimboeuf <jpoimboe@kernel.org> wrote:
> On arm64, the abs_and_addressable test fails to build with Clang:
> 
>   error: fixup value out of range
> 
> The code reference to the absolute symbol becomes adrp/add.  GNU as
> emits a relocation for it, but Clang's integrated assembler tries to
> resolve it at assembly time and can't encode it.
> 
> [...]

Acked-by: Miroslav Benes <mbenes@kernel.org>

-- 
Miroslav


