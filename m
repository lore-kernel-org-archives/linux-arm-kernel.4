Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DA4B606A33A
	for <linux-arm-kernel@archiver.kernel.org>; Sun, 13 Dec 2026 13:23:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=18doPIDR;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ViK6afL9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9+g2Z+7lGUlLB8wCgXilAZ6roXC/GuR53B/TlYZAkuc=; b=18doPIDRL8xwv8
	EU3ArR8GVrNL5HHS/AzmUxDYca4XAzdqrgVr0/su6ILu0OgxBksMstp3zCdRTS/HkZzeIT4NpefL8
	XFowdIOcfcHmVX138S/eVxgnMlqhZqK+7frMeo0raMFGay4FVvqQNneuO/nxLRZK0OFhG9nsFJkxu
	ZtWvu5hN6ioFTpuOHTdNaP2FjcM82oNXTb3N5wllsygcta18JC4/T6WIkwv/fi6JZ8U74ixSVWfuL
	zCToZHtPSugUGzTEPA/iOF8Yf77Ss2+3QCyOPNUcQnGR14t3LMmc4lCIs7Zg1P0zis0UKUEwdYT+K
	gEAbLYPNXWFEvkhYJPaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjXj-00000004xfb-0XHP;
	Sun, 13 Dec 2026 13:23:11 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcjXh-00000004xfB-1T0Y
	for linux-arm-kernel@lists.infradead.org;
	Sun, 13 Dec 2026 13:23:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2077E4374C;
	Sun, 13 Dec 2026 13:23:09 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FB9A1F00936;
	Sun, 13 Dec 2026 13:23:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797168189;
	bh=9+g2Z+7lGUlLB8wCgXilAZ6roXC/GuR53B/TlYZAkuc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ViK6afL9cC9DMlRfc1uegzE/QimP+/dTaSQf6PR8ntoWhqEXBhYe1MgrxnA737GWu
	 8Hvt0pZs84l7UB7kK/uLQHqE7f2tWVbqCEfBYzuZXPDdQnrLIfKMgLFRQjtdG/P2OE
	 Oztbt0z44wEbXqach75vRa2+JF+FpBFmlr/Q12kB+2XRwoSVXCtRtt18CI8hXIv2L9
	 kWl3ZxXG8ENc+TyLQ4wglru7T9sUpUvpvsblVJo6CBxjPBE7vuASYTmDOamPmYLrDJ
	 myBFolXa/IykV0l/VS2XqVisqtd2rC7vZyxlip3x42Ues6peLlUpDF76xXi7kP3ILm
	 IIo5U8Ftg/nwQ==
From: Will Deacon <will@kernel.org>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	shechenglong <shechenglong@xfusion.com>,
	Jonathan Marek <jonathan@marek.ca>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	Jinqian Yang <yangjinqian1@huawei.com>,
	Thorsten Blum <blum@kernel.org>
Cc: kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Zenghui Yu <zenghui.yu@linux.dev>,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: proton-pack: Remove redundant fallthrough statements
Date: Sun, 13 Dec 2026 13:22:34 +0000
Message-ID: <179710141548.2798471.12305244637060104822.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261106005952.1369-3-blum@kernel.org>
References: <20261106005952.1369-3-blum@kernel.org>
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 06 Nov 2026 01:59:52 +0100, Thorsten Blum wrote:
> Consecutive switch labels do not need fallthrough statements. Remove the
> redundant statements.
> 
> 

Applied to arm64 (for-next/misc), thanks!

[1/1] arm64: proton-pack: Remove redundant fallthrough statements
      https://git.kernel.org/arm64/c/296a279b0867

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev

