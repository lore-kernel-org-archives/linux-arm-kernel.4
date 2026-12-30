Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF8F9606A682
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 30 Dec 2026 10:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=giHsG4MB;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Q1yxF4la
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=+05Xrm3CEx2qGjZLeEJdjoFgWRLL9GpKaAxu4hUDDv4=; b=giHsG4MBfkoHof
	yNUjgTfMJc8OcfPHjbeUR464QxpB7g+DZotL1UeHt8NfhgJrj1oF1tnPZXzQf3SxeYhn+G1/KXKQV
	nT1BoXpPzFyd5mPt/nYojRbpAORsgvOrpe8w9wTJw9kOLKiL274CqcbP9i/aAo3C4MdDdJkEFrm+a
	JBgl2Mhe6XUGBAzBgKHgPhNCjIwEMA0v6uu2jWoGD81qwpyxPEhjTObhYEFRhrrq/6G0GR95AX1yg
	I4JInHeW1BSkYYaL0grmfrkFKH33a4M4VLSp7yVVZ150i28WigVNh2U1DslVU5sIoD7Of0iVafsgB
	MyN2Zt2YlUg6FrxpzpPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirE8-00000005TlA-3Mea;
	Wed, 30 Dec 2026 10:48:16 +0000
Received: from mail-dl1-x1229.google.com ([2607:f8b0:4864:20::1229])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xirE5-00000005Tie-0LTr
	for linux-arm-kernel@lists.infradead.org;
	Wed, 30 Dec 2026 10:48:14 +0000
Received: by mail-dl1-x1229.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so4299202c88.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 30 Dec 2026 02:48:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798627692; x=1799232492; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+05Xrm3CEx2qGjZLeEJdjoFgWRLL9GpKaAxu4hUDDv4=;
        b=Q1yxF4laqIhas34RylATkC/d7ECF0nhzLcRj41qwR+ZS67aerZxhvWoiS9EUqzzqEX
         E6lACj/La3vcOlbmcCm1h+fS4EqeY5kC7C7cAoInU36BhtDODujK+/nTUHMxTvY+bI+w
         gcTHO6RfF2g+7OEC+fVEoZbrFDPlHvCmmLa/DwSmP7FfLJmyIIJmhosOBEy3+4QyOVyF
         8Ks7AEAcprSKh1LTZiaid4JNw455O4hoGkkdK6Mz1hLZrg49D4nAxhvA9Djfb4ChOL3/
         4LV9eIskYHtH8YoZI5AwwErS/8zQOC159c6jr5IuBbHaouAdoRuA+ASp+REI4yEv52pP
         HdXQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627692; x=1799232492;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+05Xrm3CEx2qGjZLeEJdjoFgWRLL9GpKaAxu4hUDDv4=;
        b=JCDYyWPjBq5bGBpB8nzZwV7dEC/tDWk0u/z9up7s8ifnsWg/ebCrPT5b0/ts9k8oV7
         URazYLF1ENAINRmCIjdhFlk/xMl3x6uGYfVVj7BIDyMNET+jS7U/LmLRx6NJLT2zZiSw
         wU3YVEfTQseUd7MZPHyRx18YNKpdb9qPr2AzJ4BYHh6PKaNZpP0mmrcHN/qH32fOBhHL
         PtssXzc/bfWdF3d6Iu9KvfEQSBGuFT4rVEmS30XD9qKXKxhTfx2XQ+NlvilnoXDW+m1G
         8YRaECc0PCDMfbJb67nIuB6ZH60JNLpQ1kdQqeGr3oc3Etyw52VFrMWmRYcx/lqYRETC
         wRXw==
X-Forwarded-Encrypted: i=1; AL+hErGd6qJLAqB+5n9TdZyiYo4w9PFEMqm4z1pwZgwQ2o9vrdl+WsB3uCHLKcWANj8+soXedOqqdG026P6YMhxX9RII@lists.infradead.org
X-Gm-Message-State: AB4q+uH0EDxPQfb1UfHp8KYyphUaYvvG5EMZ3XMghjbwVREdEg6MvVQR
	sm+nvkDwtvaF5DDycojAD/uBfdiXayhFkM68ySw11ngKjVonSng5CbeO
X-Gm-Gg: AZFdTZeOgQ22pOPN1IHTL0WT0tx1Rr38c3MHbwUDGVyc73MA7CSQc8LQGiTGoSeKmt7
	GBErqlbwb9H+AbMOGWsxLHCShL1vT7aQErwXTI+xS7Xs5CNUpgJwOx3tUa/GhDpPRy1NbEZw5wC
	KfQLzxnYrP88uBXIc/rxDAkVf1VlaOZqHuCn4FPMY4/w/ilkyjZa10qlhz9jYN2fKN9SBAzpK38
	bWkRC7oh4NmXGee+LvOfpcuDWqpfW5ipafuSIASRQbE0LhSyjHfDuCwzHxjCdocjXx1i/y8auyW
	wD6ay1dOTQp7d9esPJ6R7Y5nN9LvW83tPsorOwL+qJWjXCUkdmA9SsE4BlkgDH9s9obiTGKXZnG
	U7ryx26hgl6Rb8OYzJ/OiV0h7RQl1HmEK2SP4kCKuxGq5+nD74/nVuhMbUWRmo19g89tSFUjCO0
	zmrzOOezSPwYB7m7i2N8f/2NFEHXrTWUxiMzvMlZUUalJVqXCY2xGMjNLa8TB4igoWCFKi2NuXU
	fQ4po6hekzUmPECKimfRdXcCEr15Ahfu712J0Ti7xRikaZ0hcm7/lnmeUDzO+aMnmRqG/76hD0U
	ykQU8W8Mqf+IaPUodLCJO98rnI72tWRKcT55TlmYgc+olzOhFswOjen24j9K9P5UkjgqQ5U1wLb
	eA9EZPd51XkcyPpIG
X-Received: by 2002:a05:701b:4506:20b0:1b7:7c3d:5521 with SMTP id a92af1059eb24-1c9b7f9c489mr25453010c88.15.1798627691699;
        Wed, 30 Dec 2026 02:48:11 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm97859539c88.7.2026.12.30.02.48.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:48:11 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Jakob Unterwurzacher <jakob.unterwurzacher@cherry.de>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Jakob Unterwurzacher <jakobunt@gmail.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Tony Lindgren <tony@atomide.com>,
	Joseph Chen <chenjh@rock-chips.com>,
	Lee Jones <lee@kernel.org>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-input@vger.kernel.org,
	mfd@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: Re: [PATCH 1/4] Input: rk805-pwrkey - enable the wakeup interrupt during system suspend
Date: Wed, 30 Dec 2026 16:18:03 +0530
Message-ID: <20261230104757.11546e813e24-utsavbalar1231@gmail.com>
In-Reply-To: <7bec766f-14b1-4eac-96c7-d7f1cf38021d@cherry.de>
References: <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-0-cb12621c1fb4@cherry.de> <20261029-dev-tiger-v7-4-pre-20261028-tiger-suspend-b4-v1-1-cb12621c1fb4@cherry.de> <avUGEQhSKlko0Fm9@google.com> <7bec766f-14b1-4eac-96c7-d7f1cf38021d@cherry.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261230_024813_124272_70E7DC59 
X-CRM114-Status: UNSURE (   9.29  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jakob,

On Fri, Nov 20, 2026 at 02:42:57PM +0100, Jakob Unterwurzacher wrote:
> With this, rk805-pwrkey can use dev_pm_set_wake_irq with no issues
> (tested on RK3588-Tiger).

Same here with the RK806 on I2C (PamirAI Lapis One, RK3576, v7.4 plus
board patches). I use what Dmitry suggested:

	err = devm_pm_set_wake_irq(&pdev->dev, fall_irq);

Without it the power key does not wake the board from s2idle, with it
two of two presses did. I have not tried deep sleep.

My tree also has IRQF_NO_SUSPEND on the i2c-rk3x interrupt, and I did not
test without that.

If v2 of the key patch still uses devm_pm_set_wake_irq(), feel free to add

Tested-by: Utsav Balar <utsavbalar1231@gmail.com> # RK3576, RK806 on I2C

Please keep me on Cc.

Thanks,
Utsav

