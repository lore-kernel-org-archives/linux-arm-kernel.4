Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3795C606A31C
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 21:09:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1bIEdZfq;
	dkim=pass (2048-bit key, unprotected) header.d=cressey.dev header.i=@cressey.dev header.a=rsa-sha256 header.s=key1 header.b=R/eI1n4u
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:References:In-Reply-To:
	Message-Id:Date:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:
	Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=eOgVsz3TmRhHspC32atrT6buJTlgpMMLET5jtweEO/I=; b=1bIEdZfq6ubNxd
	D0DL3CgIOlQ6DBOxf70v+8fzw0SJDAVU/huJIB9XWNKXHU4ZSYo7B2HllCIBTQ7FRlOZwwAAg4F8y
	7EhRS/ukgt40qs2GbJdAyCudtX6cRbBFM0pYz89Ohy9TAYi6ZEauP+t9pqAvWu2/KJcK4LYCo2gMJ
	HhOinwQ5LPDRztTDxZM66EGpbh2JSMT9XWaVq+cgKgVuwqW6/nJtBy0MuLPLZcV5Xtv5/ILaaY/2c
	nUR6mj9QNHrRvxIuWBCoHiDviH63LUeLJT9zBWxam2gHevRiz1qEUJisA1K6qvKmB0rLSxn9sA/IC
	PtW3JpsLRBEGUrxTnKfw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafx6-00000007LEA-1KYy;
	Mon, 07 Dec 2026 21:08:53 +0000
Received: from out-70.mta1.migadu.com ([2001:41d0:203:375::46] helo=mta1.migadu.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xafwA-00000007L1q-1QgC
	for linux-arm-kernel@lists.infradead.org;
	Mon, 07 Dec 2026 21:08:02 +0000
X-Envelope-To: linux-arm-kernel@lists.infradead.org
DKIM-Signature: a=rsa-sha256; bh=eOgVsz3TmRhHspC32atrT6buJTlgpMMLET5jtweEO/I=;
 c=simple/simple; d=cressey.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796677665; v=1; x=1797282465;
 b=R/eI1n4uTT3+Roi0lcfXQwa2LVIE4FN1J5+EXm2z70b34W23M8RRezYKAD71Nayd/2nr/JDP
 297ACZNTO312j/qc+4JVp6ImRpNnR8qb56Y0OnBtFByILnIx+AtFA6j/SBMgg3+PWQqEzJ3Ud0i
 ukR1WEMzrJRRnf6dQW1huhNqVdQBnIF6rV4gLSyWSrd+7QazYMtxj2rRJESTR1EJPClNClsB1aa
 U0hBdcDdpho9SNUR+CB2RNlyuKdQrIM/zuju9izn2X2egoTOc8bdzPY8ewdkhgG/xPzuEWj2sUx
 a/RrCifBNMRnPe6rWc63pHLcchWv+A2cDUaCJgSPpBo1w==
X-Envelope-To: linux-arm-kernel@lists.infradead.org
Received: by smtp.migadu.com with ESMTPS id fc18894c4aee3ff8;
	Mon, 07 Dec 2026 21:07:34 +0000
X-Mizu-Trace-ID: fc18894c4aee3ff8
X-Migadu-Flow: FLOW_OUT
From: Ben Cressey <ben@cressey.dev>
To: Kees Cook <kees@kernel.org>
Cc: Junhui Liu <junhui.liu@pigmoral.tech>, Manivannan Sadhasivam <mani@kernel.org>, Nobuhiro Iwamatsu <nobuhiro.iwamatsu.x90@mail.toshiba>, Michal Simek <michal.simek@amd.com>, Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, Jerome Brunet <jbrunet+clk@baylibre.com>, Paul Walmsley <pjw@kernel.org>, Samuel Holland <samuel.holland@sifive.com>, Emil Renner Berthing <kernel@esmil.dk>, Hal Feng <hal.feng@starfivetech.com>, Nathan Chancellor <nathan@kernel.org>, Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, linux-riscv@lists.infradead.org, llvm@lists.linux.dev, linux-hardening@vger.kernel.org, Harry Austen <hpausten@protonmail.com>, Changhuang Liang <changhuang.liang@starfivetech.com>, stable@vger.kernel.org
Subject: Re: [PATCH 00/11] clk: Set __counted_by counts before filling the arrays
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Date: Mon, 07 Dec 2026 13:07:13 -0800
Message-Id: <20261207-re-5fb4b4278814@cressey.dev>
In-Reply-To: <202612041547.9D0124861D@keescook>
References: <20261203-clk-onecell-count-order-v1-0-2b0e4e8d9ea6@cressey.dev>
 <202612041547.9D0124861D@keescook>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_130755_087298_94B50025 
X-CRM114-Status: GOOD (  10.42  )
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Kees,

On Fri, Dec 04, 2026 at 03:49:24PM -0800, Kees Cook wrote:
> I was considering moving the Clang version support for counted_by up to
> where counted_by_ref isn't broken, as that would "fix" this too, and be
> "future proof". But it removes coverage for old Clang builds.
>
> I'm fine either way: if the clk patches are tolerable, we can do that.
> I'm just worried there will be more instances of this problem sneaking
> in.

Brian has applied the clk patches, but there is at least one more
instance. I have the same fix for a dmaengine driver, where only Clang
20 and 21 are affected.

Should I send that fix, or would you rather raise the Clang minimum?

Thanks,
Ben

