Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D2E9606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 29 Dec 2026 10:36:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=j/PqaT4z;
	dkim=pass (2048-bit key) header.d=kemnade.info header.i=@kemnade.info header.a=rsa-sha256 header.s=20220719 header.b=dx9A24BU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=obmSuPGqc4tLfV6+39OZvxvwHQHwt/p0KhgwaIwNGEI=; b=j/PqaT4z5kHPVr
	V7u3cAfwUgWrwueaHknqqzHyFZ75ANCUwFaZR0hbHXUhb8ku61Br7ql68KcpiqTzxbbpCJWOeBPTH
	fe7a+QkEIMOOB4VPP0wk9QLVQSaUsRg+ecivk6RKQTr3DGml30oo8YHY7sMMCaq1chqsEjfazIiR1
	TlvLs7EwzKviiESXIMxm9zvB+h31iW9AM7xer7dnlv7MqKQMBW/L+Q0hAuPbSG1Dk6DZwu/ARiCuM
	FcOl/wbXGa2mkbtTe49hw1RgnQTeP9Je1jGeztqB6IxjIcLdVyg+TKPaLF3bz39fMvAcHyVrvXVT1
	WVKOF1P4uCLNoPfZL2lQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiUYi-00000003nT3-219h;
	Tue, 29 Dec 2026 10:36:00 +0000
Received: from mail.andi.de1.cc ([2a02:c205:3004:2154::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiUYf-00000003nSh-3ZxI
	for linux-arm-kernel@lists.infradead.org;
	Tue, 29 Dec 2026 10:35:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=kemnade.info; s=20220719; h=References:In-Reply-To:Subject:Cc:To:From:
	Reply-To:Content-ID:Content-Description;
	bh=obmSuPGqc4tLfV6+39OZvxvwHQHwt/p0KhgwaIwNGEI=; t=1798540557; x=1799750157; 
	b=dx9A24BUs0BK+8kQ/EaE9iooVOXDVyhf2cNjXpq+N094w21jgusStg+hS+MqAv4/RdQSFJ8jThY
	jgq6+pzmkKDg+/bE4A6oY/lGQuPf64FrSObSkPKJwukBjh5KMSkci5u/4Du6Z0KayyuYopbCoI5jA
	H3+WPblzAZAkB47IHRLS9i1zufLWGmW7XfI+GrvjYmOjc6PyafwZFdzFwJuV928sVcUpF1ENjS3Tb
	Ts9f+dXphSyg3HdV2KtFLqDupOpnGR/OzCDaTXOCknwILCka0qDsiI+66v5jHS7lscLXNmrV9X/pQ
	v37hUABkKhYobql4Z/1d9VzcMHhqGqfBr7xg==;
Date: Tue, 29 Dec 2026 11:35:49 +0100
From: Andreas Kemnade <andreas@kemnade.info>
To: Yuho Choi <oss.patchbox@gmail.com>
Cc: Lee Jones <lee@kernel.org>, Jonathan =?UTF-8?B?TmV1c2Now6RmZXI=?=
 <j.neuschaefer@gmx.net>, Linus Walleij <linusw@kernel.org>,
 linux-arm-kernel@lists.infradead.org, mfd@lists.linux.dev,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/4] mfd: rn5t618: Set up the IRQ before the power-off
 and restart handlers
Message-ID: <20261229113549.0a542f3a@kemnade.info>
In-Reply-To: <20261229060013.3907266-10-oss.patchbox@gmail.com>
References: <20261229060013.3907266-6-oss.patchbox@gmail.com>
	<20261229060013.3907266-10-oss.patchbox@gmail.com>
X-Mailer: Claws Mail 4.3.1 (GTK 3.24.49; aarch64-unknown-linux-gnu)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261229_023557_900841_A8C0DC41 
X-CRM114-Status: GOOD (  12.21  )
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_2 autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 29 Dec 2026 05:56:24 +0000
Yuho Choi <oss.patchbox@gmail.com> wrote:

> rn5t618_i2c_probe() installs the power-off and restart handlers and then
> calls rn5t618_irq_init(). When this fails, as it always does for an
> RN5T618 or RN5T567 with an interrupt, the probe returns an error with the
> handlers still installed. After the module is unloaded, the next restart
> calls into freed memory.
> 
> Set up the interrupt first.
> 
What about using more modern hander registration, including devm variants?
There is devm_register_power_off_handler() and devm_register_restart_handler().

That will prevent the issue from reappearing if someone adds something and
does not change order of initialisation (not relevant here, but a different
story with the ntxec change in your other patch).

> Fixes: 0c81604516af ("mfd: rn5t618: Add IRQ support")
> Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
> ---
> Tested with an RN5T618 that has an interrupt, and a second probe.

So you have access to a RN5T618? Then I would send some RFT patches to
improve support for that chip and enable common functionality between the RC5T619
and RN5T618. Then we could also reduce the irq_init() failures instead of
only handling them correctly.

Regards,
Andreas

