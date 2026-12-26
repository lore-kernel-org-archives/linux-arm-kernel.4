Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA67606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Sat, 26 Dec 2026 19:09:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Z74bZvsC;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zDDkruDG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Content-Type:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=YinoW9Rzqj1/C6+5Je4ZwYZpeQiQ6ayBgo6QNkPo9AM=; b=Z74bZvsCPiZt/G
	skWxrKVA+9iJe9uDMQTnWShMYPPT20FOr7NgbhaxN1M4Ag6PIrF3Z/LAGsuc8baOnpFPwZm8WYsQi
	NPZ+QIwULj7UaRXoZE5g1eaYzzBvUpVTkXILc9EZwX0iPJ22IU8FK+fWOxI38dAURNFuV5X+oUEMs
	vvWxIbNC7NoJ75bCpifUXhi9r/vkoHFT3iwDzCw+/wEOjXQFtaWgOPF4e0EuildxJp9/7iAi3AgfI
	jQexwS9BvuOeRO/wyZlCcbOF7Qh79Fsmiqe1toaQpNTuFzTT7hUOWTgO3IRrGMPdA80EAtl9wtJdB
	3rbuWPyRWctLFglo+N9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhX8w-000000006m6-271Y;
	Sat, 26 Dec 2026 19:09:27 +0000
Received: from mail-ot1-x32e.google.com ([2607:f8b0:4864:20::32e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xhX8t-000000006lk-1VC7
	for linux-arm-kernel@lists.infradead.org;
	Sat, 26 Dec 2026 19:09:24 +0000
Received: by mail-ot1-x32e.google.com with SMTP id 46e09a7af769-866154e7ca4so1518777a34.0
        for <linux-arm-kernel@lists.infradead.org>; Sat, 26 Dec 2026 11:09:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798312162; x=1798916962; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YinoW9Rzqj1/C6+5Je4ZwYZpeQiQ6ayBgo6QNkPo9AM=;
        b=zDDkruDGhhfV9tWIm5ToNOhRy7YbmA/zuaImqxsCcOghYKd0Q42b/QD6kTKthH6f/C
         OEIHaV4WbnrvdGnqerGUOCnNpSIjXFIPQbD/C25YIcjD1un7bmphzyDUMN7LYNzYth9U
         Kxn0mqvy4ERUbs7cdTJS/IuIn9OnCqp4mzTO9nClFIy/G19gBxZ+Dkw4BhFjbWkghoi7
         PEDf0oPEd5/9ADzcDxAjF+9tt1zk9AYg6tJ2NQJ7ptXTNpZVrxIkZ4Ftlj5IXFqFxfo3
         XFVMDDGQBLlO53qdD8NcPUk3sRPH8E67d9GvmlsNGgaKPJClDalAEVoprA34ZZflKwID
         u15w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798312162; x=1798916962;
        h=content-transfer-encoding:mime-version:content-type:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YinoW9Rzqj1/C6+5Je4ZwYZpeQiQ6ayBgo6QNkPo9AM=;
        b=KfN1IhISxbwa0iBMAaJHLY6WxvIJM4lbG0mbNNKunVT2Bak+Yz8d+kXXuTsHyLckHu
         FKhCBCwawre9+5KhGSPhd2nDWE3ZZUjvEQHx337eChe1z7UVrsgHqZtKEkoUgis7OfeN
         oRI8MlG/skD+wq89sUHh89FU1ieyGQtxFO9XCTL7fdO5NN/X8OyKmeQSUXETFhoOre8K
         lRRK7RSnlz0kvj0aioOHaf4GYlVfjUFr8jCFSVDP69rI6UVjqtqKjWMJMoTKQmy8W5nf
         VfkjOLixTdPNPzPKG4o62buFaGgv4Nk9vhsszpS0/NQhYs3P36H/EvtMl4h/ht44W9KB
         8bCA==
X-Forwarded-Encrypted: i=1; AL+hErEuu9Bo8OlBNObV8DUMMNodP7su9r4/zQscTecrV9PAvgFAHeVdZF+Guq43bi/m0JrrytUffesEuNq+OgGCzFH+@lists.infradead.org
X-Gm-Message-State: AB4q+uGt9cRM76sf5mUsKmwaAPlYmxJU0lwrxdscxb32O44KNmGq6cky
	yLvm82uXWJe9tDE/vFS8hRznqXel3j+8Bj36lUSG25HBOOSyPBOMAEOaYBADEvaF
X-Gm-Gg: AZFdTZcdbfxOt3kXNX1CutQP71wmYTC9+BmKOrjX1fGMCLEBRqO9BhR2UhPde4PCnGQ
	kAyaxG+jkNetm1gRQhSZFGnlI1eOCamwGARZUCTOiPW/ZnVu+aEZkUTUkfeCAHJdpZCVTLdFr/c
	Hhx/G/tG/GYqEV74sXY4ynWBsuTPIsnHxnShPldKihcPKBDY2h4jE28m/v5WSoevd91KRFhBAlI
	M+T9u2ZYGRx8mHBN572UdZ8us05AL/1qA4QocQbqBHYAF0BTvu6uAz5eja352p/pfOzqtIhZTby
	5bOmNFa+96TAmfOXrnhX4JM9ZgBTXGJO6TvqzLl1blsPgrVzEBg8qs0GLu+Ei9Fvi+o4BOQeTll
	VyKRiMrZyIYZYgneyd4OCAvJj91yf/8nS4ximLoqhuo/a6Hj7gX4zQ86OgvuLW62fyzwhE+cuK4
	0F8eMQbsy8lvepLseRvyYsFgnUt2L64PSVK4ayKRDUkfOWmN0/YZ8iHs0o4GaWgSAzUAD3ylGpl
	dPlUQYYTl03v/UYY3AKoGNXDhPQuKxYzlm0WpPISPqCAX2Ro8Y9YQsh3MURSqtNM5/Cwhc4yPpm
	62afMke85mjjU3+G5hkDA3sP8AHGvT0DiMXjhJJhkUBF6P1LJIIj8ClJGjRiCtpRQqgC1YQprBC
	DDMjfdx0ITFUXMJscymHWALi1S+f6A1+3TIwPWKkFZajY
X-Received: by 2002:a05:6830:2b07:b0:81e:abb6:749f with SMTP id 46e09a7af769-86683ff5fafmr12795393a34.8.1798312161814;
        Sat, 26 Dec 2026 11:09:21 -0800 (PST)
Received: from AMD.home.local (dhcp-9-244-10-60.gobrightspeed.net. [9.244.10.60])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1dbed4sm23587399a34.17.2026.12.26.11.09.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 11:09:21 -0800 (PST)
From: Enzo Adriano <enzo.adriano.code@gmail.com>
To: wens@kernel.org
Cc: Linus Walleij <linusw@kernel.org>,
	Jernej Skrabec <jernej@kernel.org>,
	Samuel Holland <samuel@sholland.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Norman Herms <dockseed@proton.me>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	"Alastair D'Silva" <alastair@d-silva.org>,
	Daniel Golle <daniel@makrotopia.org>,
	=?UTF-8?Q?Paulo_Jos=C3=A9_Rolim_Braga_Filho?= <paulojjj@gmail.com>,
	linux-gpio@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] pinctrl: sunxi: Fix automatic voltage detection value on A733
Date: Sat, 26 Dec 2026 14:09:18 -0500
Message-ID: <20261226-1905Z-a733-pinctrl-rev-reply@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAGb2v66SPP4rKPT6H4hLwH3kPUSO8VeX8jDAZ1wS0xRUOBWtkw@mail.gmail.com>
References: <20261221131357.2904549-1-wens@kernel.org> <20261224-0345Z-a733-pinctrl-auto-reply@gmail.com> <CAGb2v64589urv4Uwek-i_j_7ZZWysQRos6d2joO9-Bi0vN+G1Q@mail.gmail.com> <CAGb2v66SPP4rKPT6H4hLwH3kPUSO8VeX8jDAZ1wS0xRUOBWtkw@mail.gmail.com>
Content-Type: text/plain; charset="us-ascii"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261226_110923_460900_9E5BE171 
X-CRM114-Status: GOOD (  15.47  )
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
X-Spam-Status: No, score=-6.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Chen-Yu,

On Sat, Dec 26, 2026 at 12:34:30AM +0900, Chen-Yu Tsai wrote:
> > Norman, Paulo, Enzo, Alastair: could you check VER_REG (0x03000024 with
> > bit 15 set), GPIO_POW_VAL (0x02000048) and SGPIO_POW_VAL (0x07025348) on
> > your A7S / A7A / A7Z / Orange Pi 4 Pro boards? For example:

My Cubie A7S is Rev B. I read these today on the vendor 5.15 kernel:

  VER_REG            0x03000024  0x19038101
  GPIO_POW_MOD_SEL   0x02000040  0x01155550
  GPIO_POW_VAL       0x02000048  0x020bac80
  SGPIO_POW_MOD_SEL  0x07025340  0x000aaaaa
  SGPIO_POW_VAL      0x07025348  0x0000000a

  PC, PE, PK              00  1.8 V
  PD, PG, PH, PJ, VCC-IO  10  3.3 V
  PF                      11  1.8 V, SD card
  PI                      11  no supply in the A7S DT
  PL, PM                  10  3.3 V

I didn't check the card's mode today. In November it read at about
50 MB/s on this kernel, which is too fast for 3.3 V signalling.

I also have two other GPIO_POW_VAL readings from this board in November,
with the same SGPIO_POW_VAL:

  0x020fa8c0  vendor U-Boot prompt, same in 11 boots
              PF 10, PD and PJ 11
  0x020ba880  v7.4-rc1 based kernel, 0b01 in both MOD_SEL registers,
              card at 3.3 V
              PF, PD and PJ 10

PD and PJ are on SWOUT1, which was on in the v7.4-rc1 boot. I didn't
check it at the U-Boot prompt, but Vinicius saw the same two banks go to
11 when SWOUT1 was disabled.

> Good news is that my coding agent seems to have figured out a pattern in
> the values of GPIO_POW_VAL and SGPIO_POW_VAL that can be used to determine
> the revision. I'll send a new version next week.

The manual's tables for these two registers were updated in 0.93, after
your 0.92. In V1.00, sections 18.14.6.2 and 18.14.7.21 give 10 as 3.3 V
and 11 as 1.8 V for every bank except PC/PE/PK, with 00 and 01 invalid.
That matches the Rev B readings in this thread: outside PC/PE/PK, the
upper bit is set at either voltage, as PF shows here. It is clear in all
the Rev A readings posted so far.

I can boot the new version on this A7S with the SD card on PF. It has no
eMMC, so that won't cover PC.

Thanks,
Enzo

