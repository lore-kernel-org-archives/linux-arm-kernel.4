Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D998C606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 05:54:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bUm1Zolg;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bdbqiqnf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:MIME-Version:
	Content-Transfer-Encoding:Content-Type:Message-ID:References:In-Reply-To:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=GL+DD62Ll2wM5Ex8I+8G5ARw8afTtWDikVhM36cvtlw=; b=bUm1ZolgJSfdpofC45smg8uYA0
	f4GPT/dBS4WNOyVUTYtiL0r9PqTo9Ddz8H4A7MZqt0KagDht4f9UMFXQA496WvpgjZ1wzMweioair
	x1Ye29WzqAdrFseleEVtfnxHbXoMZHTb+FzWgg8b49QsrsI4hPSVG1s8eZWdb98l+jjqSPttvR14n
	QS5I4Py6LWvt5M0qJP7cXR6Ycg7SpOtWtGMxhLy42nDE42T84tSs5/I43ltaOJnvCEA1xZN/ECfDM
	e3wOT2WWV3xqOHa9x6EK+kJUI0t4TIFQPMFaW9iDNRzEMI7Hy3C3j8Cw6Y67P/maEQ0y2mi3REShG
	wVPb/lHw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xao9C-00000008FuP-1Bvn;
	Tue, 08 Dec 2026 05:53:54 +0000
Received: from mail-lf1-x12b.google.com ([2a00:1450:4864:20::12b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xao9A-00000008Fu3-08ve
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 05:53:53 +0000
Received: by mail-lf1-x12b.google.com with SMTP id 2adb3069b0e04-5c3959a7dd4so1154324e87.2
        for <linux-arm-kernel@lists.infradead.org>; Mon, 07 Dec 2026 21:53:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796709228; x=1797314028; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=GL+DD62Ll2wM5Ex8I+8G5ARw8afTtWDikVhM36cvtlw=;
        b=bdbqiqnfPaPpo8UxOw5noA56o67dn459sNKtW6XKiL7LltwVhxPUhqo+oSxq+Qdmoe
         e5wDpDaKTWiVIvcKIVOqV8/hou6wB8VY82IivniTzlbBpeW5egI+if6hbBWer6Hy5AmK
         8zg6HO5psZ2HDFjPY16gOTZziKbb8auggoLbIJDiey3W2lsKlXyv+XQL1mMe3iuPmFS8
         rYDbT+BzPwN9FKEwWP0L7KpL2NGJjI1faFpnn0K5vr8TpgBdmROhjbYaS4eNZr6Ewjs/
         hmUB1i4CxCwPJW7fM28PxU53nmuf2aBWRRla9xkGi6Jum1fiNWGCu6ZKHPNlyU1k206a
         9Oiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796709228; x=1797314028;
        h=mime-version:content-transfer-encoding:content-type:message-id
         :references:in-reply-to:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GL+DD62Ll2wM5Ex8I+8G5ARw8afTtWDikVhM36cvtlw=;
        b=2izBee/yYNg2cKea65Ivij/U3jSfkIYvlhBFyM3/CuxuVJQdelxQXuASYJBscNYKyS
         V/O5lgn+ifddVCvcXxoa6YHlEZoydYVJLdxPcXTRFbxoe5c4awbC/IKuyX3dD5pcmP4K
         Y+3/rgMrq7Y5OKrNOwCqP/F8MZomjn2Ujb5eOduVAnisU41nKTRbW9K+1IMXi+yhvwn4
         ucLk0zFJ0apjv8afHx8LTCbrFVqvHdYpd7V818w+zKXNvMhI/XLkHRcgENBztkUHzsbR
         9mOefSQxl4ZcB8EI2duW6LQ5eg4ogNN32ddAmwJ6IQvRXYlI2B3KJ2wBH7ixdnmUz5UQ
         n0Zg==
X-Forwarded-Encrypted: i=1; AL+hErE35O1cY29/agDZgRUZwnSb7ksxizWE8Yze/rGrjq6nOfy4WNt4eQ2V7CcnLoThNZkfFujtZajtRhjjBL3vPtgb@lists.infradead.org
X-Gm-Message-State: AB4q+uH69wSIess9ehsG8A4jgMaODjnpzalz5ngy+x/5o4o9W4JFa1R5
	pH/423Y6TDXAHqR1010aOBs56EAwLFjWZbG6DtGNyv0ffoWn6pYXrnLg
X-Gm-Gg: AZFdTZfv6NtqLezWtt/US9W1HjRvhByjOpyTdNlKaTpcyq9g9+IDgIm6iPaEk5n1dSD
	6uZBU7ttrm9qj+1esy6JsOwrs7B8xHPveRayd7ohroQC4H1D99f8twpzsp9XOBQ0p+TVIHWCYh+
	uoOU5Np9GMpxCrrX7jGnR8yY32kXaBmxAz1p7wvX/sPNIDEhCDlWT8vaSndQvN2nPloHLi2h9AT
	wIQfWpdkNIWcCDocOJLIwCC+SUsJi6w3KoVCscp9j59WyqAZfybHdPJg2GIbLy/CISSJKI6bzS7
	cDZ62qfygkLFVV1dV5IWV4/CLmuqfPE48UmDhxzMjsHPOEwyFacIvqGTOh1i6GG8NS9u8PIc1wy
	jO1GP9BXAAOgucvhpzRb8Gqe0tlosSCbaAwG8CFCbRuroe6eZnAE3StnzPGVAknlpVQdJSHF7Ho
	XPTxy/UOXVdS8fDh1lhSNtrjbTI4RSnYvdKteTprmV9xfJwvEDL26NynNcdVNYrZGeNDxZIw2m0
	sDaxXSLqPNwqY396MGWd5LsYwuylA5PIaKBGC2zoo79eSHpbRjPg3pyl6mgSe+YxI0/Bl6RKTqj
	FkH1JPupTr6Rnf6ZRDnVP59LwJI3mgMqN4GbvusgyMPmJzo26zdtFfc=
X-Received: by 2002:a05:6512:12cd:b0:5c1:445e:280a with SMTP id 2adb3069b0e04-5c3861669a0mr3006487e87.14.1796709228442;
        Mon, 07 Dec 2026 21:53:48 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c391b01c3dsm2304881e87.36.2026.12.07.21.53.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 21:53:48 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: Brian Masney <masneyb@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>, Linus Walleij <linusw@kernel.org>,
 Bartosz Golaszewski <brgl@kernel.org>, linux-arm-kernel@lists.infradead.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-clk@vger.kernel.org, linux-gpio@vger.kernel.org
Subject: Re: [PATCH v6 3/6] clk: Add Cortina Systems CS7542 clocks
Date: Tue, 08 Dec 2026 08:53:35 +0300
In-Reply-To: <179669055753.4.13751204587311899583.cs7542-clock-review@gmail.com>
References: <20261129-cs7542-syscon-v6-0-553dc4c01460@gmail.com>
 <20261129-cs7542-syscon-v6-3-553dc4c01460@gmail.com>
 <179668337328.43109.6911296838204536087.b4-review@b4>
 <179669055753.4.13751204587311899583.cs7542-clock-review@gmail.com>
Message-ID: <179670921536.5.7727062866260949945.cs7542-clock-hardware@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_215352_111869_8C35504F 
X-CRM114-Status: UNSURE (   9.63  )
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
X-Spam-Status: No, score=-3.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Brian,

I tried the split provider on the Almond+ with Linux 7.4-rc5. The
Cortex-A9 global timer came up with the early APB clock, and the
clock-controller child bound later and registered all three PCIe gates
using the MMIO enable operations. Both Wi-Fi endpoints and the xHCI
controller enumerated. A direct read of the USB disk raised the xHCI
MSI counter from 195 to 202.

The shipping Almond+ U-Boot reads GLOBAL_STRAP[3:1] at 0xf000000c and
indexes seven CPU/APB/AXI rate triplets, as does the vendor kernel.
The board reports strap mode 5 (750/150/150 MHz). The global timer
counted 299,942,167 ticks over two RTC seconds, consistent with the
150 MHz APB rate. This did not measure the AXI rate independently.
The registers confirm that bits 10, 12 and 14 enable the three PCIe
clocks. The 24 MHz SerDes PHY reference is separate. I have not found
which inputs feed those gates or the PLL/divider topology behind the
strap-selected rates.

Would you prefer a first revision that exposes only the verified
strap-selected outputs, with the three CCF gates deferred until their
parents are known? The PCIe series currently consumes those gate IDs.
If a gate-only representation is acceptable in the interim, I can
keep that dependency in the combined series without assigning a
speculative parent.

Thanks,
Fil

