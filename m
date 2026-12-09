Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48BA1606A330
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 15:53:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rkr7buPG;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I6Kavr//
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=TZaK1sY/dTSVf79h87U7+Y9yhrlwknd6Opxi0KlHyoo=; b=rkr7buPG6JFX9Dvs/AIlxMdqEh
	hs/moQ+IKkaGfnj9gL/ks7BZXLhXuS5OWJRbZzyxia/7+qF6ey8jxoMeR5J7n1fFsncR2W2yHeQDV
	pid5THR/lPLDFMvMkB8pBv5EnFIApouyB/PdHV7sUcvZPuK2T7ov4H+Gkd53Nr7/f24OXUNiRNsop
	fjqYfU9ORnrXYz+1pzYC0xBhWeEkRe1J78G5WzJujwBzWWtJp3F1I1WEFQ8Wzp5MQO6oN9aGK1H4I
	wN8tjQWOuACMyso4yTsAYv4NI9gNR+0tQ7UDXA+CM/y02rZuSMtyVSi27I46zziPKVIRe73eh6WEG
	1DXSgJSw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJyt-0000000CVxC-1Hc1;
	Wed, 09 Dec 2026 15:53:23 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJys-0000000CVx4-0K1f
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 15:53:22 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 8391A62479;
	Wed,  9 Dec 2026 15:53:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E78D71F0092B;
	Wed,  9 Dec 2026 15:53:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796831601;
	bh=TZaK1sY/dTSVf79h87U7+Y9yhrlwknd6Opxi0KlHyoo=;
	h=From:To:Cc:Subject:Date;
	b=I6Kavr//XzhaFshZ5RONl5+DCtEQzCys+T+5sIp5vATWGLM2o72+niS2LHQQlgnLx
	 zzfGUDM/Cz4n3Sa6RAO8esVRjBRwN6dHCL7wwsuqAiNBIjv7o5N7zVSaQNFFrG6Bhs
	 EFRR2qwOFleBA3f8Pbuk0+o/YIssGLRuxSv6K3fogUrq/dcLCSjJMh092KI1U0X3/h
	 BrOGDzgjN/HY/vw5vvMx1N0VUXVOduQsxSIKSBYSg5mMi4FG3IQohdxhU+6XaphZb0
	 /aqznUDF/WKO8m7gKNtE1PQ00Gj11NnTP3zGYAmdDZyNmeBmUOPp6C8maM/s8Uehbt
	 v8QNY90wZzUSA==
From: Michael Walle <mwalle@kernel.org>
To: William Breathitt Gray <wbg@kernel.org>,
	Linus Walleij <linusw@kernel.org>,
	Bartosz Golaszewski <brgl@kernel.org>,
	Petar Stepanovic <pstepanovic@axiado.com>,
	SriNavmani A <srinavmani@axiado.com>,
	Prasad Bolisetty <pbolisetty@axiado.com>,
	Tzu-Hao Wei <twei@axiado.com>,
	Karthikeyan Mitran <kmitran@axiado.com>,
	Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>,
	Michael Walle <mwalle@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Long Zhao <longzhao@ambarella.com>,
	Joseph Telaak <joseph@telaak.dev>
Cc: linux-gpio@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v3 00/14] gpio: regmap: IRQ domain cleanups
Date: Wed,  9 Dec 2026 16:52:58 +0100
Message-ID: <20261209155314.2686390-1-mwalle@kernel.org>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The gpio-regmap provides two different variants to attach an IRQ
domain to the gpio-regmap instance, either via .irq_domain or via
.regmap_irq_chip. The former even has a small window where a
consumer requesting an interrupt leads to a NULL pointer
dereference. This also came up during sashiko reviews [1].

It turns out, that it is impossible to create an external IRQ domain
without a race while the gpio-regmap instance isn't created yet.
That is because it will already use the gpio-regmap provided
callbacks. Thus, with this patch series, gpio-regmap will now
provide callbacks for the individual drivers to create an IRQ domain
when all necessary fields are filled and to remove it again.

To move even further and cover the most common use case of having a
regmap-irq domain, gpio-regmap now provides helpers that can be
used in the .create_irq_domain() callback.

We need Long Zhao's patch [2] not only for ACPI but also for the
regmap-irq handling. If the IRQ domain is removed before the
gpio_chip, gpiochip_remove() would use the already freed domain to
free the remaining interrupts.

All the users of regmap-irq are switched over to these new helpers.
Finally, the last patch removes the old variants.

There is one change in behavior: sl28cpld, ws16c48 and 104-idi-48
now lock their interrupt lines and cannot switch to output while
they are locked. The remaining ones already used the locking or now
use the _nolock() variant and retain their current behavior.

Also, resource management is hard. I didn't find a good/simple way
to have a correct ordering for releasing the resources. So we now
mandate that there must not be any device resource managed
functions/allocations in the .create_irq_domain(). It has to be
undone manually using the .remove_irq_domain() callback.

Furthermore, rtd1625 and axiado didn't dispose their mappings;
that's fixed, too.

I've done a quick smoke test on the sl28 board. The core was also
tested by Long Zhao with a modified pl061 driver. The axiado
(together with the core) was tested by Petar.

[1] https://lore.kernel.org/r/20261123040142.48880-1-joseph@telaak.dev
[2] https://lore.kernel.org/r/20261118-cv75-gpio-v15-3-e3c563673fe1@ambarella.com

Changes in v3:
 - gpio-regmap: use PTR_ERR_OR_ZERO(), comment why
   .create_irq_domain() isn't stored in struct gpio_regmap (Andy)
 - rtd1625, axiado-sgpio: use irq_domain_create_linear() instead of
   open coding it (Andy)
 - rtd1625: instead of testing irq == 0, put the number of
   interrupts into the private data and use that for the loop (Andy)
 - collected any tags

Changes in v2:
 - new patch "gpio: regmap: use the correct number for .ngpio_per_reg"
 - add a .remove_irq_domain() callback and use it for rtd1625 and
   axiado-sgpio. reported by sashiko
 - rtd1625: split interrupt setup into fetching the info in probe
   and setting it up in the callback. reported by sashiko
 - max7360: make the callback look nice and keep the irq lookup and
   the regmap_irq_chip setup in probe.
 - add Fixes tags
 - new gpio_regmap_add_irq_chip_nolock() for devices where
   hwirq != gpio offset, use it for idio-16, pcie-idio-24 and
   104-dio-48e
 - collected any tags. Andy, due to some major changes, I threw some
   away.

v2: https://lore.kernel.org/r/20261127145232.814492-1-mwalle@kernel.org
v1: https://lore.kernel.org/r/20261126153600.299724-1-mwalle@kernel.org

Long Zhao (1):
  gpio: regmap: remove gpiochip before tearing down irqchip

Michael Walle (13):
  gpio: regmap: use the correct number for .ngpio_per_reg
  gpio: regmap: add callbacks to handle IRQ domains
  gpio: rtd1625: create the IRQ domain from the gpio-regmap callback
  gpio: axiado-sgpio: create the IRQ domain from the gpio-regmap
    callback
  gpio: regmap: add helpers to add a regmap-irq chip
  gpio: max7360: create the regmap-irq chip from the gpio-regmap
    callback
  gpio: sl28cpld: create the regmap-irq chip from the gpio-regmap
    callback
  gpio: idio-16: create the regmap-irq chip from the gpio-regmap
    callback
  gpio: pcie-idio-24: create the regmap-irq chip from the gpio-regmap
    callback
  gpio: ws16c48: create the regmap-irq chip from the gpio-regmap
    callback
  gpio: 104-idi-48: create the regmap-irq chip from the gpio-regmap
    callback
  gpio: i8255: create the regmap-irq chip from the gpio-regmap callback
  gpio: regmap: remove irq_domain and the regmap-irq configuration

 drivers/gpio/gpio-104-dio-48e.c  |  31 +++++---
 drivers/gpio/gpio-104-idi-48.c   |  38 +++++++---
 drivers/gpio/gpio-axiado-sgpio.c |  71 +++++++++++-------
 drivers/gpio/gpio-i8255.c        |   3 +-
 drivers/gpio/gpio-i8255.h        |   8 ++-
 drivers/gpio/gpio-idio-16.c      |  28 +++++---
 drivers/gpio/gpio-max7360.c      |  35 +++++++--
 drivers/gpio/gpio-pcie-idio-24.c |  36 +++++++---
 drivers/gpio/gpio-regmap.c       | 119 ++++++++++++++++++++++++++-----
 drivers/gpio/gpio-rtd1625.c      |  88 ++++++++++++++---------
 drivers/gpio/gpio-sl28cpld.c     |  34 ++++++---
 drivers/gpio/gpio-ws16c48.c      |  36 +++++++---
 include/linux/gpio/regmap.h      |  49 +++++++++----
 13 files changed, 413 insertions(+), 163 deletions(-)

-- 
2.47.3


