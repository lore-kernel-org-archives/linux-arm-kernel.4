Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF16606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon,  7 Dec 2026 07:16:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LPStUmgv;
	dkim=pass (1024-bit key) header.d=mail.zgclab.edu.cn header.i=@mail.zgclab.edu.cn header.a=rsa-sha256 header.s=dkim header.b=SCPrlJYU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=nbwd4nK70uBfCqKnRyaV96yHGeTfr+yXSuR/g21Kb6s=; b=LPStUmgvxu4lhqtnOXt0gqH545
	BsE8kgWnPLj1sNRBruB2Ek9oQnEL9ILfzjSEf2EMal1fobGsuHwv8hnlhyH+RsfeaqoFtX3YRtwkB
	BTCJIi9LVfuAJNXR1nfQvRwVKGaC3jDo52rcj7ZumPR7WkSCizCLUdh9/Ti7uzTdgAsyqIl9aOa1x
	dtYGIMkPL0jxFN7qeY8F3wobyRw04sPFd0Px8ShuI/A42JpA6TTZEx6IwmTaX+zVc3RECL4acylXD
	Y+aD9Yg1fX8+kpNhJ11M4Yzvx03THZtxwd4IqrFD/72xmvUuDUODhfscEe/4ayMCvXXemjEdkmEqz
	tpPiKW5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSxt-00000004kvF-1Bva;
	Mon, 07 Dec 2026 07:16:49 +0000
Received: from zg8tmja2lje4os43os4xodqa.icoremail.net ([206.189.79.184])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaSxe-00000004koP-1C8d;
	Mon, 07 Dec 2026 07:16:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.zgclab.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=nbwd4nK70uBfCqKnRyaV96yHGeTfr+yXSuR/g21Kb6s=; b=SCPrlJYUU1XH1
	TBkTQYXjvk8OnPaYYtZHkUvTcYIjOFnqa0LOEKV8ypxlDsEYuzB6Luq2iinme2SB
	R8aVxw+rmLMuSwkGmM8gYQl4bCSztb1OmIstltVRqCICG+zb9c6C/WirJXogMERr
	G7r0ZAGG3gXTe+pGTW1NSG/qTmuU2g=
Received: from dwc3_v2_final.eml (unknown [58.206.202.11])
	by web1 (Coremail) with SMTP id yAQGZQC3Lj88XRZrbVQpAw--.58836S2;
	Mon, 07 Dec 2026 15:16:12 +0800 (CST)
From: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
To: Thinh Nguyen <Thinh.Nguyen@synopsys.com>, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-usb@vger.kernel.org, linux-amlogic@lists.infradead.org, linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v2] usb: dwc3: meson: g12a: disable vbus on removal
Date: Mon, 07 Dec 2026 15:16:05 +0800
Message-ID: <179662776564.26756.1941470675185888587@mail.zgclab.edu.cn>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID: yAQGZQC3Lj88XRZrbVQpAw--.58836S2
X-Coremail-Antispam: 1UD129KBjvJXoW7WFW7CrW3uw43uw18AF45trb_yoW8ZrWkpw
	4jgrWkKw1kZF92va1DC3WUuFyrtwsxG34kGF97K3WDWw13GF1UJrWxGa45XF1kJrs5twnY
	yrZ5tw4UuF4DJaDanT9S1TB71UUUUUDqnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUBmb7Iv0xC_Kw4lb4IE77IF4wAFF20E14v26r4j6ryUM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28lY4IEw2IIxxk0rw
	A2F7IY1VAKz4vEj48ve4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xII
	jxv20xvEc7CjxVAFwI0_Gr0_Cr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26r4UJVWxJr1lnxkEFVAIw20F6cxK64vIFxWle2I262IYc4CY6c8I
	j28IcVAaY2xG8wAqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jrv_JF
	1lYx0Ex4A2jsIE14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvEwIxGrwAC
	I402YVCY1x02628vn2kIc2xKxwCY1x0262kKe7AKxVWUtVW8ZwCY02Avz4vE14v_GF4l42
	xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1lx2IqxVAqx4xG67AKxVWUJVWU
	GwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14v26r1q6r43MIIYrxkI7VAKI4
	8JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IYx2IY6xkF7I0E14v26r4j6F4U
	MIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87Iv67AKxVWUJVW8JwCI42IY6I
	8E87Iv6xkF7I0E14v26r4j6r4UJbIYCTnIWIevJa73UjIFyTuYvjxUgF__UUUUU
X-CM-SenderInfo: pzdqwxbusqjlo62juzldeovvfxof0/1tbiAgIOD2sV4tH6AQABs2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261206_231635_005890_FBAE0CA8 
X-CRM114-Status: GOOD (  12.19  )
X-Spam-Score: -3.1 (---)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

dwc3_meson_g12a_probe() enables the vbus regulator, but the remove path
neither disables it nor runs the suspend callback (pm_runtime_disable()
and pm_runtime_set_suspended() short-circuit it), so VBUS stays powered
after the driver is unbound. The probe error path already unwinds the
regulator, but remove() is the missing counterpart, leaving 5 V on an
attached device after the glue driver is detached.

Only disable vbus when the controller is in host mode, matching
dwc3_meson_g12a_suspend(): dwc3_meson_g12a_otg_mode_set() already
disables the regulator when switching to device mode, so an unconditional
disable would drop the reference count a second time in that case.

Fixes: c99993376f72 ("usb: dwc3: Add Amlogic G12A DWC3 glue")
Signed-off-by: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
---
Changes in v2:
- Guard regulator_disable() with priv->otg_phy_mode == PHY_MODE_USB_HOST,
  matching dwc3_meson_g12a_suspend(), so the remove path does not disable
  vbus a second time after dwc3_meson_g12a_otg_mode_set() already disabled
  it when switching to device mode (Sashiko AI review).

The unclocked register access in dwc3_meson_g12a_irq_thread() during
removal that the review also reported is pre-existing and independent of
this change, so it is left for a separate patch.

 drivers/usb/dwc3/dwc3-meson-g12a.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/usb/dwc3/dwc3-meson-g12a.c b/drivers/usb/dwc3/dwc3-meson-g12a.c
index ca07e813fd64..1b5bd088427a 100644
--- a/drivers/usb/dwc3/dwc3-meson-g12a.c
+++ b/drivers/usb/dwc3/dwc3-meson-g12a.c
@@ -847,6 +847,9 @@ static void dwc3_meson_g12a_remove(struct platform_device *pdev)
 		phy_exit(priv->phys[i]);
 	}

+	if (priv->vbus && priv->otg_phy_mode == PHY_MODE_USB_HOST)
+		regulator_disable(priv->vbus);
+
 	pm_runtime_disable(dev);
 	pm_runtime_put_noidle(dev);
 	pm_runtime_set_suspended(dev);


