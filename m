Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA209606A324
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 21:54:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4wsmjkcO;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aXBcaY21
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xbLhmhQUMQAMlyHKlu3xYmBPYAKzbwrh3tq2KDHdPZY=; b=4wsmjkcOqW7GBYbMkNVHAPSbW4
	tvl37iKrt27KFrNmF/o72MDE4GKB+am47ruqOtbe04jejzSmYguuNKzaKR7IviMZmR230kxlvBNxQ
	X0SbitT1+lc6DP0HSichxyngrCZbNc759RZ931tmQgAwEgW0g0tlSuBXiDJymidQpQhYiUztIDtt3
	kwG/l+98SJTQypDFVkCoGIiEqn/zNGA+elms7ogCBfxVRRTEBIRuUhvJdvIQ6xnjyUpkh+3Z67O7N
	GtXXepbJP0pVYbFa0KEOtNfHMAnhm8UAvM08bPfaHU6JYEmSd0TFt1fWUYaUVHlffoLfJwEMzVxss
	0KKfd+sg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdDzg-000000090M5-2z82;
	Mon, 14 Dec 2026 21:54:04 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdDze-000000090Lt-3G5x
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 21:54:02 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 289884039E;
	Mon, 14 Dec 2026 21:54:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4792B1F00936;
	Mon, 14 Dec 2026 21:54:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797285242;
	bh=xbLhmhQUMQAMlyHKlu3xYmBPYAKzbwrh3tq2KDHdPZY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=aXBcaY21lxDMVh7qQC3BkfQg7yi9Jab3aewHwFt/z+/+6+VqDdUpBvW9ucnSQFO5Y
	 Rv7i9+TGEtk3KVgPjbINWn33NdG1yN8nvSMhMpmEAEZR99BU5Kv9z69AehP2rFUGHr
	 pcGLo+nJ4sacBSGrhfpdN1nJ4DL8TXoxJZrH0yQXS4QhHjl27vJwvMs0V1Qetsleyj
	 +SfxLQOhENmOrOSoS5DtCvO2nyMkhZDux5oFJIpp1cMxPff8Ipx/Rt6PxA1UhbR3fw
	 FRBhlJ54M3x9asK5YqDSqYEieya9r1H0w5kEumbPDzLwN15BhpPgtbNN/VlLS9CJd+
	 Mmwgpc22dLziw==
Date: Mon, 14 Dec 2026 13:53:59 -0800
From: Josh Poimboeuf <jpoimboe@kernel.org>
To: Will Deacon <will@kernel.org>
Cc: x86@kernel.org, linux-kernel@vger.kernel.org, 
	live-patching@vger.kernel.org, Peter Zijlstra <peterz@infradead.org>, 
	Joe Lawrence <joe.lawrence@redhat.com>, Song Liu <song@kernel.org>, 
	Catalin Marinas <catalin.marinas@arm.com>, linux-arm-kernel@lists.infradead.org, 
	Mark Rutland <mark.rutland@arm.com>, Nathan Chancellor <nathan@kernel.org>, 
	Nicolas Schier <nsc@kernel.org>, Herbert Xu <herbert@gondor.apana.org.au>, 
	Miroslav Benes <mbenes@suse.cz>, Petr Mladek <pmladek@suse.com>, Ard Biesheuvel <ardb@kernel.org>
Subject: Re: [PATCH v5 00/22] objtool/klp: Port klp-build to arm64
Message-ID: <ayBktu4oEAfNciYw@jpoimboe>
References: <cover.1797232818.git.jpoimboe@kernel.org>
 <ax_LyYftvekbzc5t@willie-the-truck>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <ax_LyYftvekbzc5t@willie-the-truck>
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 10:58:17AM +0000, Will Deacon wrote:
> On Sun, Dec 13, 2026 at 11:27:52PM -0800, Josh Poimboeuf wrote:
> > This is basically just a rebase of v4.  I hope to merge this set soon if
> > there are no objections.
> 
> No, that's not how this works. Lack of objections just means nobody has
> had a chance to look at this, or they don't care enough to review it
> ahead of everything else.
> 
> The most likely reviewer for this would be Ard, but you didn't even cc
> him.
> 
> The arm64 stuff needs to be reviewed before it gets merged, at which
> point it will go via the arm64 tree.

Ok, I'll split the series up and post the arm64 stuff separately as a
prereq, copying Ard.

-- 
Josh

