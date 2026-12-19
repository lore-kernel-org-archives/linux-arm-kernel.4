Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3F38606A332
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 19 Dec 2026 08:50:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ifWMjLWP;
	dkim=pass (1024-bit key) header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=UNWswmAX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=zrx0L4GDyRt/3jGCKoicfACTn6gC44x5FVG+nWJOjgM=; b=ifWMjLWPAv088jFS/6FsEJhdEJ
	aMm7kBrhIUnYn0KWszKAaZUtC3KMEt7V1KZI+BU7MAR7xZWXIIQgyvHnQ0KyL0bW2iMvd5L+m3BMg
	Bs9Mod/X35D1PYDQpmvPLLzecMS62jT5RmKy/M0MYpL3NIPQfh7Yqw0NejzUXf/rHEOT4TtU+kZHs
	hlswGUxB5gL7GgtoDHYo6iUP6cXrkKJEeVafOCh3SrQKvDVkPr7l76AYsjupBu5wow/XXaIIF5Izd
	AkRZNeGotpse+/W2EhepFKbsG25qddMfUu5HKVj7tXbMEKTCrbdAstqumxDb3Z8MDbWFnEUGWhGJp
	tUh4T1Ag==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeq8V-00000004Qg6-44n8;
	Sat, 19 Dec 2026 08:49:51 +0000
Received: from zg8tndyumtaxlji0oc4xnzya.icoremail.net ([46.101.248.176])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeq8P-00000004Qe2-3rn9;
	Sat, 19 Dec 2026 08:49:50 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.zgclab.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=zrx0L4GDyRt/3jGCKoicfACTn6gC44x5FVG+nWJOjgM=; b=UNWswmAXKjaS+
	mYLdsSP+AQ217EBWHrpA4xm9WxiK9Ya+JzZjkMp4GCqZL7Jf6e/D6DfGsg5ZD+RB
	OGQ5k2ZRK9/VeVfddxuyUCBCQZHFtc8IOIoMx+F4g0JpTjS0jYhyaxGV6EfdBysk
	0d7oXiivesBMBHBKJ6yGxEu4RUCaG4=
Received: from [58.206.202.11] (unknown [58.206.202.11])
	by web1 (Coremail) with UTF8SMTPA id yAQGZQAHkr0bRSZrGkkCAA--.6170S2;
	Sat, 19 Dec 2026 16:49:31 +0800 (CST)
From: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-usb@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v3 0/2] usb: dwc3: meson: g12a: fix remove() teardown
Date: Sat, 19 Dec 2026 16:49:33 +0800
Message-ID: <179767017329.10732.17414628640517495332@mail.zgclab.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: yAQGZQAHkr0bRSZrGkkCAA--.6170S2
X-Coremail-Antispam: 1UD129KBjvJXoW7urW5Cr4UZFW5Kr18GF4rXwb_yoW8Jw1Dpr
	W3XFsYka1DXFyIvay3ZF40yF1rJrs5JayfAFy2g34UCw15tF1jqryxGFWYvFWfKrWfJa1j
	qr4rJa43urykZaUanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBqb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVW8JVWxJwA2z4x0Y4vEx4
	A2jsIEc7CjxVAFwI0_Gr0_Gr1UM2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x2
	0xvEncxIr21l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r1Y6r17Mc
	Ij6I8E87Iv67AKxVWUJVW8JwAm72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lFIxG
	xcIEc7CjxVA2Y2ka0xkIwI1lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4AK67AK6r43MxAIw2
	8IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4l
	x2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrw
	CI42IY6xIIjxv20xvE14v26r1j6r1xMIIF0xvE2Ix0cI8IcVCY1x0267AKxVW8JVWxJwCI
	42IY6xAIw20EY4v20xvaj40_Jr0_JF4lIxAIcVC2z280aVAFwI0_Jr0_Gr1lIxAIcVC2z2
	80aVCY1x0267AKxVW8JVW8JrUvcSsGvfC2KfnxnUUI43ZEXa7IU5dgA3UUUUU==
X-CM-SenderInfo: pzdqwxbusqjlo62juzldeovvfxof0/1tbiAQEGD2slr-5vgAABs4
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_004946_282035_7716F3C8 
X-CRM114-Status: UNSURE (   7.74  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-12.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two fixes for missing cleanup and incorrect ordering in
dwc3_meson_g12a_remove():

 1. The OTG ID interrupt is requested with devm_request_threaded_irq() and
    is only released by devres after remove() returns, so it stays live
    while remove() disables the clocks. A pending ID-change interrupt in
    that window reads the glue registers with the clocks off, causing an
    asynchronous external abort. Patch 1 stores the interrupt number and
    frees it with devm_free_irq() before any teardown.

 2. The vbus regulator enabled by probe() is never disabled on removal:
    pm_runtime_disable() and pm_runtime_set_suspended() short-circuit the
    suspend callback that would have done it, so VBUS stays powered after
    unbind. Patch 2 enables vbus only in host mode and disables it on
    removal, which also fixes the peripheral (USB_DR_MODE_PERIPHERAL)
    case where probe() used to enable the regulator even though a device
    port must not drive VBUS.

Patch 1 also removes the race that patch 2's vbus disable would otherwise
have with the OTG ID interrupt thread.

Haoran Wang (2):
  usb: dwc3: meson: g12a: free otg irq before disabling clocks
  usb: dwc3: meson: g12a: disable vbus on removal

 drivers/usb/dwc3/dwc3-meson-g12a.c | 28 +++++++++++++++++++++-------
 1 file changed, 21 insertions(+), 7 deletions(-)


