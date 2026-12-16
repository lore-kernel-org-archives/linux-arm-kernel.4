Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20394606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 18:46:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=TIcoDkwM;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=iav.lv header.i=@iav.lv header.a=rsa-sha256 header.s=zoho header.b=AkF2YM7Q
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Subject:Cc:To:
	From:Date:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=Y0A3cWSRI1oJccA+vJG17dhpzn2EjhwrjVncYONKf38=; b=TIcoDkwMcOfPOQ
	0806JroQmDhUBViG8y0mOMe49+7c8Ite7GpI1EZI/XfC6KBY+pHuMzPxAPveUgZB1PjZy7r7JAs0c
	fMwkVFkTZ8lBCaKHNLLIt6jC8ViSyfbUYoYAauyH/rCu4hPMk7s3mgfmqwgzpqRd7l9OJZMS2/nDG
	W9rXKlxk8i3s9I3BeW4MeFDJkaUa2vtm+OGUd4Rl2XYl7nTY8TQ6K+pbifRPz3gkKcxpQWMOSHaQH
	KTJ5wDBKD2kdi9rsjUoGLs/eE9GptqxEaGPOL/G23XYalWZYe5NsQ3Coh0s0CojKos+skVgD7JGYb
	cffxVtGiWHYy5P5aX0tg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdu1Q-0000000Ennx-4AdV;
	Wed, 16 Dec 2026 18:46:40 +0000
Received: from sender-op-o17.zoho.eu ([136.143.169.17])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdu1O-0000000Enmw-0g2g;
	Wed, 16 Dec 2026 18:46:39 +0000
ARC-Seal: i=1; a=rsa-sha256; t=1797446792; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=ebsubwpyPZ2qq2vYEd5ynQ9UYFJ3fzglr2Vzilg+p5herooAdkwLnMdroIQTOxnWgOl/hu1BpS7XWN2WP6Nf0BAcg6tFeax+82Kv2+sIBDwnSDBq/h6w0zsblnYpI1nc/pEtpi/ckP0BW8+YIaO4yRI7oB2p4aKFa4KatzC1mcc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1797446792; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Y0A3cWSRI1oJccA+vJG17dhpzn2EjhwrjVncYONKf38=; 
	b=Hork3ZgWsL8afD5XPnDnp2MGwK7N1L1iE/5faxqy6eRO4MBve3L1Gs8ymMP2WvYfIhQKcnbqWbGnWpTQffFUvqtTCslIQHk3PTxYfy7wenjW8d/pW37u5y1cW3MsjEY515bF1+qQfTlALqrOCCMRXVf1LC9zyVIP7/aj9A3VCsw=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=iav.lv;
	spf=pass  smtp.mailfrom=iav@iav.lv;
	dmarc=pass header.from=<iav@iav.lv>
DKIM-Signature: a=rsa-sha256; b=AkF2YM7QRYIrYqUW7fcgHCjUsxhkmsjWkBs114Gf0w1sYGcjjTYuDaHXV3ABexiMrE9Xa1scLHU25ygHSidUlDu/7lP3kY6oE7dhmK7OdZHwXZXuWa1nSLKaQXN9ME4Y/rYgIoVjLObdcwLH6dq9k+/xNqTQT5niQJCzB3c1aTA=; c=relaxed/relaxed; s=zoho; d=iav.lv; v=1; bh=Y0A3cWSRI1oJccA+vJG17dhpzn2EjhwrjVncYONKf38=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1797446789551389.1185353415219;
	Wed, 16 Dec 2026 19:46:29 +0100 (CET)
Date: Wed, 16 Dec 2026 20:46:28 +0200
From: Igor Velkov <iav@iav.lv>
To: =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@kernel.org>
Cc: Igor Velkov <iav@iav.lv>, Neil Armstrong <neil.armstrong@linaro.org>, Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, Martin Blumenstingl <martin.blumenstingl@googlemail.com>, linux-pwm@vger.kernel.org, linux-arm-kernel@lists.infradead.org, linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pwm: meson: Restore the registers after hibernation
Message-ID: <20261216-203059-re-aa4a52b4@iav.lv>
In-Reply-To: <ayJj0bqIUUdLMPA7@monoceros>
References: <20261120-pwm-meson-hib-v1-1-606e947b2c1f@iav.lv> <ayEqawwE_zKpjMEK@monoceros> <20261215-192809-re-730f2d8b@iav.lv> <ayJj0bqIUUdLMPA7@monoceros>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_104638_475547_7092C889 
X-CRM114-Status: GOOD (  11.80  )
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
X-Spam-Status: No, score=-5.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 11:13 +0100, Uwe Kleine-König wrote:
> On Tue, Dec 15, 2026 at 07:31:57PM +0200, Igor Velkov wrote:
> > After the restore REG_MISC_AB reads 0x00000002
> > (PWM_B_EN only); writing 0x008000c2 back starts the fan.
>
> So the minimal fix would be to just restore REG_MISC_AB and rely on the
> consumer to reapply the desired configuration on resume, right?

For pwm-fan, yes: once pwm-fan had rewritten the duty cycle and
PWM_B_EN, writing REG_MISC_AB alone was enough.

A correction to my last mail: 0x00000002 was read after the fan speed
was set again through hwmon; right after the restore REG_MISC_AB read
0x00000000, with pwm-fan disabled.

>
> > The other consumer on this board is pwm-regulator for VDDCPU on
> > pwm_AO_cd; it has no suspend/resume callbacks.
>
> And is pwm_AO_cd disabled on suspend (because the consumer of the
> regulator does that in its suspend callback)?

No. VDDCPU has regulator-always-on and no regulator-state-mem,
pwm-regulator has no PM callbacks, and the SM1 DT has no opp-suspend
for cpufreq-dt. So the kernel leaves the channel enabled, and without
the patch nothing rewrites its REG_PWM_B on resume: it keeps whatever
was programmed before the image was loaded until cpufreq next changes
the voltage.

Igor

