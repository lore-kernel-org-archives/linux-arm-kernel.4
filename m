Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 478E9606A330
	for <linux-arm-kernel@archiver.kernel.org>; Sat,  5 Dec 2026 06:36:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yPgwrKGM;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FN6li509
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=sE4DeI0lSpH5tMkVBHO6WJ/+IGDpQI5jbKOLVu8mqzs=; b=yPgwrKGMwJ3MPbAnq/VO+EFe/T
	+zgcLy5t+RPhOIgzA64BvKA/ud5g3mFoqvQsraidZhhLzpfC7yCye8xh5QRdniJXZ07Mv/vy5mj8x
	N8PCYDykCkHIOw93gYQaHdERpI2JpLNmHaR5/n46NPB55yCp65KQjOUz/jc9pxz2Sst/FuqKjpe2b
	q2eAYRZg6kuVPKf0kBPO8dWb+AtLqlHfCT6ZyM2/m1H1aqd/+BVrEoDn2BidLGdEFP0XtYR9BuBnJ
	HYcLBNmQa1n5Lj0IxlrcQLKBzNm1m1ljnli+DsR6/g/GEe/9+vJC6tjAZN19Hs4Fs56Id4hdvGDPZ
	EAI35qsQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZjN8-0000000248V-3PBZ;
	Sat, 05 Dec 2026 06:35:50 +0000
Received: from mail-dy1-x1335.google.com ([2607:f8b0:4864:20::1335])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZjN6-0000000248B-1jyz
	for linux-arm-kernel@lists.infradead.org;
	Sat, 05 Dec 2026 06:35:49 +0000
Received: by mail-dy1-x1335.google.com with SMTP id 5a478bee46e88-33fb4680717so7745eec.1
        for <linux-arm-kernel@lists.infradead.org>; Fri, 04 Dec 2026 22:35:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796452547; x=1797057347; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=sE4DeI0lSpH5tMkVBHO6WJ/+IGDpQI5jbKOLVu8mqzs=;
        b=FN6li509yg2Rj1P+YySAh3hVvozQKn4UOhcEVRDIEZQvYdHk5Rz8NtYrhY0nrwgPxF
         BWRE/s6GD8/6NNTE1zdtClkiR/x8gW8cSPcjo8cCbSeGMZRj0hm69ckhBx6SelMImxFP
         an6Pl13FWsWsWsp0J/4tUWBAmedxAagWjX3sl/pl1gBpilmyiIwKC4ZhzOhXHp921I9c
         dEvDQJuzgXOslL/0gctRzZl4B5JmD7ePh8PYjFNpIoHYT2QdHlZd92eY81xI+UVwAW54
         simvXuQ2EcVrmlHlcv2TG3tnKhRj3l0dXXkXobrHTEhHN4bdHI312iTS6+Hp73gRfpU0
         bdyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796452547; x=1797057347;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sE4DeI0lSpH5tMkVBHO6WJ/+IGDpQI5jbKOLVu8mqzs=;
        b=uS6ZNPX75v8tYm7BgbNsWKHuyTs9teDWOfHW3D0BEzzJllRMkCbdh/g1N1CgQsFTbO
         qoumP2f9GhD+WF/tQKQkxjlc6IWNMvUK2JJWGRYeCNfJiAlPNbIt7ooL8+sxZumGSRGd
         G96OWd3COCWPGoS3HEdMkUZgPUJ+qgp2g26vjKMHoakCa9zqeXychkJPG2hXfUeiqVOl
         5aHV760PkgLNIHhNXQaBUnwfDDLu21ZCpnoPmE3HWw4l6GIxgrkySFWUCVxIhUutbS1Y
         eNvlsh5tTphbtZ3d6tJB7/jr5Er8Qve2UnMYJ6JUktQURHKTkjipVndLWYORhyo59XdR
         gIlA==
X-Forwarded-Encrypted: i=1; AL+hErFRoQLKEfqxG0gbeDYDLqIBxoB0KxOIWHgrKGNtwsze7WqEuboWQdxQfqCr3qqqWfNQn35q65HXZLgAW+3oGH+x@lists.infradead.org
X-Gm-Message-State: AB4q+uGB0t6bCyt2L+heyjn2lVMSSt5FYPVdGbIQCbA1ils4IkC1ql49
	2EffYdmc7ySmidozdEL8gZ//vBa56RoNUe9F5Pz/8wTcHg0q5v6jWFcB
X-Gm-Gg: AZFdTZd1PQfbw4dlyt36I23kzi4+/4kphtCbVvI+y86T+IWoTBqY8JptTescuCFLkO1
	L7OCfbF35LqD2YY21LuPujKpV8/DHU5iEo76x0p567AUT1JoZn7CNwKLfBrvLrzbwMX9abdFrh3
	JTcXNzlLcBgq6G/wym46OYn39JCJrhdoCGmRoTSyJb69DnF6YpCtW/G8B2SuwgAq27YU6HU4XbM
	Ltlea9Wlm3XFpfXgJ7+ieBjGnCEd8RIusTvv/JnClwQlI3Im6TIUGOpNh65GZHW3OXgN0GNdhnh
	x8OjdV3Uq86Lz5foY5RtiG31q0PolRwXSSi81UAH0JZxgMeARHcpH632soWjALo+y8UnrGz4Fzc
	lpwHYbi5MsD5lUr5CiK5X6KLzkR9N1MbFIt3JzHPDnRNcD6wTVVQhpDsTOuSB5cpS3yqd7u0jtf
	VndLu1sllJntWdIpW++cO8vKAa1v65F0Isb/tnqqpSpbj5SQpc12ireVmYDngZZ7N0yyGTc34ep
	UfI489je9kJkm2LW/jKgzQIyw9pCbPOIqCgfTlzISS5wm8nV3f9NRIIRn/4fX/PCw8AEz0iDVdy
	g1zh3s1fyzgH+8sjTR7vdMMfUOTcKlsT0fNqs32IoHFIekGQkSx03cmuRbNa1rY0zw4=
X-Received: by 2002:a05:7300:d084:b0:369:21a:dcca with SMTP id 5a478bee46e88-387520dbfe2mr4070830eec.10.1796452546997;
        Fri, 04 Dec 2026 22:35:46 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218c602sm20884183eec.7.2026.12.04.22.35.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 22:35:46 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Richard Genoud <richard.genoud@bootlin.com>,
	Nicolas Ferre <nicolas.ferre@microchip.com>,
	Alexandre Belloni <alexandre.belloni@bootlin.com>,
	Claudiu Beznea <claudiu.beznea@tuxon.dev>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>
Cc: Praneeth Balasubramanian <praneethb2002@gmail.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	linux-serial@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Pengutronix Kernel Team <kernel@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	imx@lists.linux.dev
Subject: [PATCH 0/4] tty: fix a stack overread and missing locking in serial drivers
Date: Fri,  4 Dec 2026 22:35:32 -0800
Message-Id: <20261205063536.2519566-1-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_223548_463771_4B6F2C77 
X-CRM114-Status: UNSURE (   9.92  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -1.8 (-)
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

These 4 patches fix bugs that an LLM-based audit found. The audit checks
code against the rules stated in kernel comments, such as "the caller
must hold this lock" or "drop the reference when done". Each changelog
explains the rule and the path that breaks it.

The patches are independent of each other, and each one can be applied
on its own. They are against next-20261204 and also apply to mainline
(007722b8211f).

None of them was runtime-tested. There is no reproducer, and I do not
have the hardware. Each one builds without new warnings with W=1, and
checkpatch.pl is clean. Details are below the --- of each patch.

Tools: GLM-5.3 drafted the fixes and changelogs. Claude Opus 5.5 checked
each one against the source and rewrote parts where needed. I reviewed
every patch.

Praneeth Balasubramanian (4):
  tty: hvsi: fix stack overread in hvsi_version_respond()
  serial: men_z135_uart: do not release an unrequested memory region
  tty: atmel_serial: take the port lock in console write
  mxser: take termios_rwsem in mxser_set_serial_info()

 drivers/tty/hvc/hvsi.c             |  7 +++++--
 drivers/tty/mxser.c                |  1 +
 drivers/tty/serial/atmel_serial.c  | 15 ++++++++++++---
 drivers/tty/serial/men_z135_uart.c |  7 +++++--
 4 files changed, 23 insertions(+), 7 deletions(-)


base-commit: 29beb21c21ada7207692b2d69fc58dcd15dab6e9
-- 
2.25.1


