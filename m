Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B37B6606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 16:54:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QUdmVgB/;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XzIVSCIi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=B9zIsGU8S/AH9WKTY18vq5BwfhLLYlBJdXjQJfNfXk8=; b=QUdmVgB/qPMDPwsnRnSnmyn9Ts
	csJHPUrTVgcDEv4Fcil1Cr4cqF2y68kjMcInoIulaKosafJI1CPjy3vm6nLduFd34erXGf4EZ+sjs
	SOo9XWw9rasGDifRU0VoKOBIbN9S5dLvA+E32+v36DZNRPhwRdxF/aDUJ/3gKThJwFiBaDlu+oxwO
	vXjp8BhATMA2wuFU6Zn9qNhq4ygIiDRKnPNhLZKfADu0/Uhh0hCxI4zo7AX/0z4sI5zzP2AXZCxAy
	kqewp1a6ciZL55Z9byQFXPkNui0/AC+ZEt5CTc27RuU2M8qBaTi6KqMSr88RZ5zvcN4wEqAlllqNt
	MfOk663g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9JI-00000008HZE-3PaM;
	Mon, 14 Dec 2026 16:54:00 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd9JD-00000008HWP-3lmO
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 16:53:56 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 2ED5C61838;
	Mon, 14 Dec 2026 16:53:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 27D311F01564;
	Mon, 14 Dec 2026 16:53:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797267234;
	bh=B9zIsGU8S/AH9WKTY18vq5BwfhLLYlBJdXjQJfNfXk8=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XzIVSCIiwxuhqhqA6Usc4eAvg/M/gycX5Zg0HBeb2leG9Q/4pjULWCuMHEkauGO+C
	 DbGyLLGKBdG15ALI0ACMwDmSO03LTr/8TpxvuzA+033W/Sommkdq/O2Gg8iVO2bIEc
	 3FvRfS5jmtnTEpT+ARFqmTCcdD4PuGGVlxASyTgnYlhov8PWgwWSd5c8jL8eUlQXHC
	 dwlFupmB1KLlTysrhF7uqQF2tMSpnsniW+GoVw5qJqMqASSZggBQDgXLN5LidDJ2Z2
	 4KZRl6sbUYCRoxH1CIOee0ks9jZQiUX7egxOGcXZnfn1RFLUpR6IhS95MLffkVUXiT
	 n5ARe5aKuFsCA==
Date: Mon, 14 Dec 2026 17:53:45 +0100
From: Andi Shyti <andi.shyti@kernel.org>
To: felixmarti@microsoft.com
Cc: Ryan Chen <ryan_chen@aspeedtech.com>, 
	Benjamin Herrenschmidt <benh@kernel.crashing.org>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Billy Tsai <billy_tsai@aspeedtech.com>, 
	Brendan Higgins <brendan.higgins@linux.dev>, Tommy Huang <tommy_huang@aspeedtech.com>, 
	linux-i2c@vger.kernel.org, openbmc@lists.ozlabs.org, linux-arm-kernel@lists.infradead.org, 
	linux-aspeed@lists.ozlabs.org, linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH 1/2] i2c: aspeed: clear bus->msgs under lock on transfer
 timeout
Message-ID: <ax_1-cCbG4Oddk1A@zenone.zhora.eu>
References: <20261212-i2c-aspeed-v1-0-eb797754ee51@microsoft.com>
 <20261212-i2c-aspeed-v1-1-eb797754ee51@microsoft.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261212-i2c-aspeed-v1-1-eb797754ee51@microsoft.com>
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

Hi Felix,

On Sat, Dec 12, 2026 at 10:33:18AM +0100, Felix Marti via B4 Relay wrote:
> Callers such as i2c_smbus_xfer_emulated() allocate their i2c_msg array
> and data buffers on the kernel stack. When wait_for_completion_timeout()
> expires in aspeed_i2c_master_xfer(), bus->msgs is left pointing at the
> caller's stack frame while bus recovery or controller reset runs
> unlocked, and bus->master_state is only cleared when it equals
> ASPEED_I2C_MASTER_PENDING. A racing interrupt on another CPU before
> recovery/reset masks interrupts can therefore dereference bus->msgs
> after aspeed_i2c_master_xfer() returns -ETIMEDOUT. In addition,
> aspeed_i2c_recover_bus() issues ASPEED_I2CD_M_STOP_CMD when bus->msgs is
> NULL (both at transfer start and after timeout), which previously hit
> the !bus->msgs error path in aspeed_i2c_master_irq() instead of
> completing bus->cmd_complete.
> 
> Acquire bus->lock first on timeout; if an IRQ already completed the
> transfer (bus->msgs == NULL), return bus->master_xfer_result directly.
> Otherwise clear bus->msgs, bus->msgs_index, bus->msgs_count,
> bus->master_state, and bus->cmd_err under bus->lock, mask any armed
> master command bits before running bus recovery or controller reset, and
> allow ASPEED_I2C_MASTER_STOP to complete bus->cmd_complete when
> bus->msgs is NULL.
> 
> Discovered by an AI code review agent and drafted with assistance from
> GitHub Copilot (Claude Opus 5.5) during OpenBMC AST2600 I2C timeout
> debugging; the cross-CPU timeout-vs-IRQ race window was not triggered
> directly, and the patch was compile-tested (W=1) on i2c/i2c-fixes and
> regression-tested on 1e78a080.i2c under 2-SMP qemu-system-arm (-M
> ast2600-evb, CONFIG_PROVE_LOCKING=y; no physical AST2400/AST2500/AST2600
> silicon attached) using a loadable module inducing timeouts via
> disable_irq().

Thanks for your work here, but I'm a bit sceptical about
accepting speculative patches generated with the help of AI.
From the very first few sentences I could tell that this issue
had been identified by an LLM, which is not wrong per
se. The problem is that we end up fixing non-existent issues
or extremely rare locking scenarios by overcomplicating the
code and the algorithm.

I'd like to see fixes for real world scenarios with real, valid
error logs. Otherwise, if everyone starts accepting speculative
patches, we'll end up running kernels whose behaviour we no
longer understand.

Anyway, I'll leave it to the aspeed maintainer to ack this.

Thanks,
Andi

