Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3A57606A31A
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 24 Dec 2026 09:19:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GiCDHz+x;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=igVtzBZg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-Id:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=DeHzKv81q4jc9BLxvRdZ62yX9qF6lW13Qf0fSUC5xLg=; b=GiCDHz+xocyYCt
	JHIPj1N6as+4epeynkVfr4qT3PmAl9QAAfZVHgV1QePlE3XNVmoWuIyd7GQq7fhGt3cFYsbMgSc2c
	jID/aYfnBULobxpBIILI4pJzMqwsmLjNKGja9YeTg5vJm2wn9XlCQxGhzx2upnSjM1gRxl3S4jbJ/
	pHSKPfOp0Zf1qA+YP0fK9CckxOwnwLrb0SR3YmqDXLs07VwqZjOo4qRMxrs38zYDk0NQJdOafR+Cw
	zyED5gLvg00x4x/BHuEiCBHp/qXAzncaAsElajnQM5N6M5JdYn05GFKebw2k9jqyuNXmyNFZOYmSg
	A9bz1lCQvQ+E2vcg8UVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgez4-0000000EkOX-3c1H;
	Thu, 24 Dec 2026 09:19:38 +0000
Received: from mail-ej1-x62e.google.com ([2a00:1450:4864:20::62e])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgez1-0000000EkO2-3jrX
	for linux-arm-kernel@lists.infradead.org;
	Thu, 24 Dec 2026 09:19:37 +0000
Received: by mail-ej1-x62e.google.com with SMTP id a640c23a62f3a-c59b602888cso414310466b.2
        for <linux-arm-kernel@lists.infradead.org>; Thu, 24 Dec 2026 01:19:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798103974; x=1798708774; darn=lists.infradead.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DeHzKv81q4jc9BLxvRdZ62yX9qF6lW13Qf0fSUC5xLg=;
        b=igVtzBZgcZ3GMMvTXqMtUmsoB0gP/xewxk1wbEuigRcbrKfNpbPtn1w5xqCqeTkum+
         rZR5jmqDfBnBCNKx43Co8VehP7poSKZv3I80cjgGgOCTWZgtqHbtaUyG14XKK2/YdVzH
         Ssf40QfjWVsNEWx7jSwA9KXaJyog4xzAZdnLOjwOelAAoJ/j4A6mEIUfsi8t+xp9g632
         7LVzrSG8Nrl2gtdCbI9Av20icVvR/6b+abjRLEH9cjvxrmzAttgmLWjmQOiX2kiTN/Rv
         I5igwHv3AmHTjiJGrVMD+9ZEp5LsBCf1orIPrn3Iuva2/DsVrSTawh1pQ2MK5X2Elf1c
         qzuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798103974; x=1798708774;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DeHzKv81q4jc9BLxvRdZ62yX9qF6lW13Qf0fSUC5xLg=;
        b=vRlerY1B+IueLbtaKFK2El6vXy+bqrTXuB7ukSGJYlwUSoQFYwIRLcFRR8/VrpcxLp
         f79I5ZasyxrDisweisXKQFmOLwktRlYK3PZr+nXrgbJ3Mdh0oSpFRVf9CK8sYnT8FS9a
         T3ZY8znEALd9Iqypslq8HA0JMt2ngy7dBhemmwQJtCpx1YAAIJAxftC8c5yS1sjtIZkY
         RWF5o3IamgjPsjJ6TB+Ujr6Cnb7lv7p1e11G/Hss7ADxEjUTGcOlEFyYylEKIHEelxCR
         vZbTptM1r56ODLNhhkZsm1scHEWAwtOD+c0C8Cj1mWxxfZ0KvY8CWDqWmwF/AHgi5hbX
         PB/w==
X-Forwarded-Encrypted: i=1; AL+hErGCCMygPA+mqwPNhuEynrmskxa7wBd+SMaoSTqWzecpPOZkp8xXj3SNcr4I9ek2BJglpiwWEIzq+ulbnVyLCED/@lists.infradead.org
X-Gm-Message-State: AB4q+uFpRhPXq3WomwwBi0Jk/quT0am4ILiTdOm3ZEfUYpyt2MfjraFZ
	ADRt4cckqwJkI9AtMOWEd9CN9hNq35iDFWS3GRSP7NjG0dn8cIOL93IR
X-Gm-Gg: AZFdTZd5I1eF+ghuZQVTWsBHCqB+AK0xZSKiKvMO/A0dMTh5bG4n50sYyxZNQv9nowb
	+nWmzJjt6/itFUXgjOfMuSUdk3ijbztieS2VDxfJYfbOetT9d5Oi/qolxYLVNb13nFpIIEDXoCn
	Uy53JKvdzzcsjlnciXyEIH+vBt99Hb+kgAv4gc1iZbhG71l3F7KmyesMASIjMoCif78xxDJWNQb
	5+wlyEPqw2iW77ZzCEVAsIjpJnEEpuxrjTrq45cHtUU3CAYNMtlbvuS3xQGW5UDQI7iZKmgJEwv
	/7YTAwtQ+RJrUweHCJv+HHVNfsOJevhIyuRpgU0zm/iOVgITmJ39GFeyo06WvCds2ggtjUi/ERj
	Mji6KE8ubp2vgjSZyeX/65yuQvbGakWNlOAkts9iXIT9CBfOSrW+2o+ARbKEGWn0CbnBe2gq4+e
	P4PCjuv/j4VoM4uoFZnr8NeQZukXEYL/XiWr6mVb0WT2qBTfy1TwR7mOWxqGyUaxR+Qt6Zy8apv
	vbT272C8CIpb6+Ra5gXsn4wlNmyW5DBc31IjN8lT/mak45hs0KELVct3xx0bXTsowfsXCOfpvz1
	atTrGBI2cuyW+ToA6XVfw15eSXk4WTYKJo1d+/m0DANmw3tklvGoj/ReF/tO7g==
X-Received: by 2002:a17:907:1991:b0:c56:7a27:5989 with SMTP id a640c23a62f3a-c59ea80cd6cmr554417066b.18.1798103973292;
        Thu, 24 Dec 2026 01:19:33 -0800 (PST)
Received: from dev.Default ([2a0c:5a86:4d07:5000:3c0f:a5ff:fe86:2946])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374f0sm417230566b.59.2026.12.24.01.19.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:19:32 -0800 (PST)
From: Agustin Santiago Isasmendi <isasmendi.agus@gmail.com>
To: =?UTF-8?q?Stefan=20D=C3=B6singer?= <stefandoesinger@gmail.com>
Cc: Navid Ghahremani <ghahramani.navid@gmail.com>,
	linux-arm-kernel@lists.infradead.org
Subject: Re: zx279128s pinmux questions
Date: Thu, 24 Dec 2026 10:19:30 +0100
Message-Id: <20261224091930.141300-1-isasmendi.agus@gmail.com>
X-Mailer: git-send-email 2.30.2
In-Reply-To: <1788cYgeQXGFPznZDYNvNQ@gmail.com>
References: <fWpK6nqqTOKOq96a3X8SYQ@gmail.com> <t3-pikmoRouYvbxuO07nTw@gmail.com> <20261222151252.981074-1-isasmendi.agus@gmail.com> <1788cYgeQXGFPznZDYNvNQ@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_011935_978934_19492074 
X-CRM114-Status: GOOD (  17.95  )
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

Hi Stefan,

On Tue, Dec 22, 2026 at 21:30, Stefan Dösinger wrote:
> I think in my submission I'll move the pinconf code (but not pinmux code) into
> the zx297520v3 specific file.

That works for us.

> Though I recommend poking the CRM registers to see if you spot clocks or
> resets here. On zx297520v3, the pinctrl does not get reset on reboots.

I tried both on my H3600.

The configuration does not survive a reboot here.  I changed the pull and
the input enable of GPIO6, a free pin, and rebooted with syscon-reboot.
In U-Boot both were back at the values they have after a power cycle.  I
don't know if the reset clears them or the first boot stage writes them.
I did not try a watchdog reset.

There is a clock: bit 0 of the top CRM register 0x14, which Navid's
driver has as ZX279128S_TOP_SYS_CTRL_PCLK.  With it off, accessing the
pinctrl registers hangs the board.  If nothing touches them the board
keeps running, and the configuration is still there when the clock is
back on.  It is marked critical now, so nothing turns it off.  I'll use
it as pclk in our pinctrl node.  I did not find a wclk.

I found no reset that a driver could use.  From U-Boot I flipped the bits
of the top CRM registers 0x04, 0x08, 0x14, 0x48 and 0x4c in both
directions, as far as they are writable, and the GPIO6 settings did not
change.  The exceptions are bits 1 and 7 of 0x08: clearing either one
hangs the board, even if it is set again right away, so I could not read
the pins after that.  Clearing bit 6 or 12 hangs it too, but only after I
had read the pins.

So for the zx279128s the reset should stay optional in the driver.

Agustin

