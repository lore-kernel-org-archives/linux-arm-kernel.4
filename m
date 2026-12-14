Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A204606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 01:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=JVx5mAZh;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=OmJJa+g9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=9Lv86iktn20K5icDxlIFppc7ijFb0nMhG80ioaqZ/x8=; b=JVx5mAZhhC5fPY
	UlcP8ZbH14RPkFAMGLvgpMK+Splr3ByDXmCuhWL3LbaeRNT7fTLKBxSzQq0U7S5m8iqwRXpelv1GR
	o2Jk/ax81NSth4UzPweBWNMJ+sCUKx+m9fGzMb6gT+6NkE28zJbCEPg80Nf+1y0VEGNCVWePPNc+4
	pOpUbKSYSEP1u1ik5KUz7c/7xuuCaGZjggY//Ahda4EiS8UEM0U77EHVT9sG8BD+uzPhouZdX3TIW
	y/eB7TjLv2XBvnIrH2eogOusL1l+yvYh0J3nwR08HG8OWaepOecO1OUf46ts0VQKhspvnKbBhT6ZU
	Itrjfb5KBMezpJ6+0fRQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcuqD-00000005xCw-1MAo;
	Mon, 14 Dec 2026 01:27:01 +0000
Received: from sender-op-o17.zoho.eu ([136.143.169.17])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcuqA-00000005xCK-0MJX;
	Mon, 14 Dec 2026 01:26:59 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797211613; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=EQYlnPM9Jdbck9/z6FnhUUbpGBYwMwLBsnZjCIJ8OZmgRZ+c1NbB3jLr/n658v81bBB4odd0WDk/X5rvMDOSnwkwMRknBnnIcPczapAtmKCfopjPC0i1u/AT7tx2hlnELvL3eKmcWVfZom6Bz2RRn1LDMPTqfxlCrgs66/4zABg=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797211613; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=9Lv86iktn20K5icDxlIFppc7ijFb0nMhG80ioaqZ/x8=; 
	b=fBuGPu2h9SudshbhTGk07pis+Kk5hX6OyVv5lx0LBZFv940sc/qCfpy4ZWgrQbWxlYhqnoZle3CvsfVd03MGcmlKPG2Mo03JY084aOtNiWuraOsMPp2vIc/pzRzj8IW4NqVLZmmTenU1ydGma7nNUgeldNQzl/DQkta71q8YdqE=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=OmJJa+g9KVU5dZR/HTXf6gArr5zMeJVLE6b7BPIVneIM8/kJyuAJRcHxYcVGUxxl55+St2b75PtrIcGl4lEyO2+8HUyPFQ/oAXjfdN9+XMZbXbzy6az7Rcu2lUbc0EucwC7jkV/UDrRyNoJ7+cWptyC4+VdZ6gWygYk2Dt13LQ0=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=9Lv86iktn20K5icDxlIFppc7ijFb0nMhG80ioaqZ/x8=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797211610919410.4557583572713;
	Mon, 14 Dec 2026 02:26:50 +0100 (CET)
Date: Mon, 14 Dec 2026 01:26:49 +0000
From: Igor Velkov <iav@iav.lv>
To: Alexandre Belloni <alexandre.belloni@bootlin.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-rtc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org, iav@iav.lv
Subject: Re: [PATCH] rtc: meson-vrtc: keep the alarm across the hibernation snapshot
Message-ID: <20261214-ping-meson-vrtc-thaw-v1@iav.lv>
In-Reply-To: <20261117-meson-vrtc-thaw-v1-1-b58a2c3919d3@iav.lv>
References: <20261117-meson-vrtc-thaw-v1-1-b58a2c3919d3@iav.lv>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_172658_427573_B966D2C9 
X-CRM114-Status: UNSURE (   4.59  )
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Gentle ping. The patch still applies to the current master:
drivers/rtc/rtc-meson-vrtc.c has not changed since.

Retested on v7.4-rc6: with the patch, hybrid-sleep with deep wakes on
the RTC alarm 3 of 3 times (BL301 prints the remaining time); without
it, 0 of 3 (BL301 prints alarm=0S).

