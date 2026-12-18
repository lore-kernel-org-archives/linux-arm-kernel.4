Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 825B7606A332
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 18 Dec 2026 22:43:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JeJylIyy;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=e7hDEMYe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+Ze2++vyv3oBPZdXGfWiV/u+B42WjG38ObqBkLIyIS4=; b=JeJylIyywdNVLu
	NeekzYUXUDcwnMDpqeUFDWRcvRU7jQdIzREGDTW4Z2ocRgnaPnkOUs0ocsqWzXmUbF/vt+HG6zPMN
	mCrqBvaw0M82LqOkGmhoTS/43uo96hjYAXRc1YRKID+NCN1voTm282Fe2Eoe7S9hxrBXegYxwvlVO
	Ze5F1Hc5SAOGtFhiavzgnACe3fy6dPViIykDXtk3cAFp+HRA/mZngujpka1gx01H/sL+dhYDRRDOe
	upKw1chOuaZEpvImzSGhGpTsTAlKhCzkrmeLN15HNcHPwbZVfui7XfoKXqu4EWayZQvEMgVYRXpt1
	/JaB+9QLszZRmVSQHf4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xegg1-00000003kB0-1vwl;
	Fri, 18 Dec 2026 22:43:49 +0000
Received: from sender-op-o11.zoho.eu ([136.143.169.11])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xegfy-00000003kAa-1R6n;
	Fri, 18 Dec 2026 22:43:47 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797633816; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=fNEZ+zwg7pw07VdSi/U9CPuvYV/axhJl9ddZ//TA8LKrUXfdVBOTO1RrFhybQKNuJThDD2K8CsRcg+MYKIBPaTi8LDop5VF7MurL7VyrcJ6DXrmMHeVKwC9AKYxEFmjhJeyHHpELIEX8PWCTY2HzpwhZXarTyBlfV6rX9A9VQec=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797633816; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=+Ze2++vyv3oBPZdXGfWiV/u+B42WjG38ObqBkLIyIS4=; 
	b=NauvWbByFiqEarimPplK8QujOOEoSkaTzG5I2fKRCt9NEqyo6MEXEwIB4UhEbSgWVYj3S6Qqy7eqiNsi3XFlkJCg7OH8uiULQervlcylwc3Ws4tcGwXWfy98irxJwZrccwW4p+svzgTDrVLJeQIgB8LXQI7F/gN3TzRUMzlprKk=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=e7hDEMYeG30jjP4INYXazEUEwvgtm+VfraYbK59Ko3GMbK/DEIQmF9b2BoS5Mn3AGamp4r29V/GjeeYZszobl2HmT5A8T61mS3goNMZb2fLmdTxI1KBl7PLSxx0JGYwxGQlmFnj6QAj9pzlpb932T9gKuKtgHZdon76GYgkorWg=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=+Ze2++vyv3oBPZdXGfWiV/u+B42WjG38ObqBkLIyIS4=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797633814397636.5421726191173;
	Fri, 18 Dec 2026 23:43:34 +0100 (CET)
Date: Sat, 19 Dec 2026 00:43:33 +0200
From: Igor Velkov <iav@iav.lv>
To: Thomas Gleixner <tglx@kernel.org>
Cc: Radu Rendec <radu@rendec.net>, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org
Subject: Re: [PATCH] irqchip/meson-gpio: Restore the channel setup after hibernation
Message-ID: <20261219-003525-re-5d8593e4@iav.lv>
In-Reply-To: <20261120-meson-gpio-hibernate-v1-1-462fdd55810a@iav.lv>
References: <20261120-meson-gpio-hibernate-v1-1-462fdd55810a@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_144346_560314_4BC7F4AF 
X-CRM114-Status: UNSURE (   7.11  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-5.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Nov 20, 2026 at 01:14 +0200, Igor Velkov via B4 Relay wrote:
> Save the register block in syscore suspend and write it back in syscore
> resume. create_image() calls them around the snapshot, so the image's
> own setup comes back.

Ping. The patch still applies to tip irq/drivers.

Retested on ODROID-HC4 with v7.4-rc1 (pci/next), rebooting into the
image without a power cut. Without the patch the registers came back
wrong in 4 of 4 restores: the PHY interrupt lost its polarity bit, and
in one of them the PHY and RTC channels were swapped too. Twice the PHY
interrupt ended in "nobody cared" and was disabled. With the patch the
link came back after 10 of 10. The link on this board also needs the
RTL8211F fix I posted to netdev
(<20261213-b4-rtl8211f-iner-v1-1-43b0b9e619ac@iav.lv>); the 10 runs had
it.

Igor

