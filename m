Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F48E606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Mon, 14 Dec 2026 07:47:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ROcPzOjn;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zXvRACOl
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=cqaVX7a5vBOAV6aP9ELJ6itcztj7RIrLNccWo3YgYyM=; b=ROcPzOjnw8Hx9E
	BdwObmMBS6vErpXjYpi89So1lE0rDasg8tbrdO6qT/s/Zk2oKjI+R1hAjewvTuByp0GtjqEV7Nvun
	tRmiSJyMzvdlHvmVV70z+2cVbP94P18shrkFx/bcotQ0p8zbjqmUntcOQ9/Gy+soEoqs8p2i6MBx5
	LFoBczgGuniE1FBfyYdJE6yuu84bDgDWoXWod6TTMp76JNlJI76Zc1W0mxMo+wdtgUxrrkf1lvr+f
	zh0AXNixZo+cAXA+Ue1sxyfcRd+VHPay/OYIm5hd2s8HoSQ+na4omW+uIkpqxBG8Or41s/EJYDh5A
	ODO942GyNKGjjqq5Ow6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0m8-00000006Xgx-1ciz;
	Mon, 14 Dec 2026 07:47:12 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xd0m5-00000006Xel-3FZk
	for linux-arm-kernel@lists.infradead.org;
	Mon, 14 Dec 2026 07:47:11 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so25125125e9.1
        for <linux-arm-kernel@lists.infradead.org>; Sun, 13 Dec 2026 23:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797234428; x=1797839228; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cqaVX7a5vBOAV6aP9ELJ6itcztj7RIrLNccWo3YgYyM=;
        b=zXvRACOlToN7wSWYehG6McdF6EB5Wm/6OU+n9l4njFpTX6XqEC0sjoxgSNXO24+XE2
         Rk4zDTk+newn6r3n3klHULL+JKM8oL5PqFdJx22wOn75YdrY8PqBAe75e6m7CiVV87d0
         RpF5LrnF7Py9qo5IptRa2ZX0yF1DDHs82LROPSMnqkdKg60YkaDE0VRxoU0/7CzUPptw
         RVORkIu/isUVW5XF5n+8LGtLKaa2Grxp3vEE8wU338C1AwUpdGbhkTr+w69DdytckRN2
         gBadxfC+B/4XE3sTghyfazV3/vE1UFILhEnK6/RQyPgXIBwpUbLLbon/0c++sVSw7e2D
         lDuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797234428; x=1797839228;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cqaVX7a5vBOAV6aP9ELJ6itcztj7RIrLNccWo3YgYyM=;
        b=gR+XQV8kKrAuk1TASK9fXvWNXHfMfG5HyE6spxQipHG5nJiNq7yxqYMJhr4BOWqiPE
         ktPEaH/Z1h8tTn0szjNrgwoD8tbHR9ObTz6jdapsNOb3nC6/90t3kVgZYAgN9dyOl8ws
         /E/uHMS1sxjD0OrB6qsAuZEPIXMqAIq0b5f+ynPojJScp4rjX8Qi9t/++vCpJAEqZuT3
         lZkefGLyylrkGXrPHR4BkCr3fx+GRAcmWv/g8FW3OE3PhSXZ88Uqo9Z1Ep2BdQHbhoeM
         B5UJ/gXXvsut/LVAmICBuAG+QUmcrE7puOC4JobWAOJ6S25YuvNYTyk6tOVTAcLnOOlV
         qEpQ==
X-Forwarded-Encrypted: i=1; AL+hErF+5RmfBArnkTpk572UlUMQU5jmYxAip/Kwn94tq7+EFfT8JLu/YOglBE0GiYVSgtJcb1ljGasbk3mwJRaGcAqu@lists.infradead.org
X-Gm-Message-State: APuU4Z/58MyEeDjQe7FwGhXLfS/LU/dqRvh0bEoWBCsc+n7Qz78LOUIl
	ZpMpJbqGNsjqfiS0gl15u7LwhexSdi0QdlVZEgR+kQv80fU7aBJ3a3Z3
X-Gm-Gg: AZFdTZcbeuVGtg0GaRlL26q6OIGASluU6jivK3gXiTuXVbxIfkXTvVC+IOL8Yxrkybh
	+ZVhaz3iHNXIQsLf2y88b/phB6U+9aOncugnC/T08hlibrR0JTo1Qaj03tScDsG0kgC7dib6bwQ
	U3K6XYQrtRoqX868ZScUK+UsEracrdOg/+yYxoDhb5N0XgVycV5ajKSjbN3OdDxM10miRGTJmer
	5ItkvCKESieftCDhJvV2sA8q63p0uRvun5T2eKjMgiCNGBOvImPx0yQ/YmtJgBZ6NfiXUGkN2+y
	sS1PaFwN3VRX/4yCHaJmCCOHtxf8OlsJFNcS4Ufajak6NSPejmBna6QTUPdOoaspx8AYg9tu0+W
	INyUhmCLHli9CT21h7LVCDI7SBTcjv4nccTWyFvdLWJRCfDSxL16Jhjw5KAOLHDd1b/IOM9cEUF
	aNqP+r0tefnOJyFgao46kZwPl9Jxk8jQrByU+LGroVtlzLQ9oHr1mzEbXNXJuR+2xnoa6SsXX3O
	hXzn5zI8sQXODaBKb2re8V4jY6pZE+1bvDHIm5iVi2kmmE5nszVSX9cYnWBssc5ahqD3Bz47s0r
	1OoGC4oW07DW3VW/eSYeFbIxV4JuowB5HtsFuz+SmifKnRotEZD4dChbFGIEe0u5+5Lwm7NXKah
	DiTEb9WOCyXNmca41kQs2KwVxkGBoQLapfIOjs9a5Lz4dkBq1cK7RSW0JACZoClCWIc33TJ9t4o
	2SR6HgxfsrTcorLjbr
X-Received: by 2002:a05:600c:4e89:b0:4b7:6942:39bf with SMTP id 5b1f17b1804b1-4bc368a6145mr93517895e9.28.1797234427681;
        Sun, 13 Dec 2026 23:47:07 -0800 (PST)
Received: from navid-pc ([2a01:4b00:a856:6220::a10])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d8dacsm220062245e9.15.2026.12.13.23.47.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 23:47:07 -0800 (PST)
From: Navid Ghahremani <ghahramani.navid@gmail.com>
To: Linus Walleij <linusw@kernel.org>
Cc: =?utf-8?q?Stefan_D=C3=B6singer?= <stefandoesinger@gmail.com>,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	arnd@arndb.de,
	linux@armlinux.org.uk,
	robh@kernel.org,
	krzk@kernel.org
Subject: Re: [PATCH 09/24] gpio: Add ZTE ZX279128S GPIO driver
Date: Mon, 14 Dec 2026 07:47:06 +0000
Message-ID: <20261214074706.1277649-1-ghahramani.navid@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAD++jL=TeOkPDq+xwGdUHdvJx31VtvGR9X53wJS0r0J9s2yLqw@mail.gmail.com>
References: <20261010130024.177503-1-ghahramani.navid@gmail.com> <20261010130024.177503-10-ghahramani.navid@gmail.com> <aV_PM_GzRW6aLmK6NF7ttw@gmail.com> <CAD++jL=TeOkPDq+xwGdUHdvJx31VtvGR9X53wJS0r0J9s2yLqw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_234709_834384_6224F5E8 
X-CRM114-Status: GOOD (  11.43  )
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

Hi Linus, Stefan,

The interrupt registers of the old zx GPIO driver work on the
zx279128s. I tested it on my H3600 on v7.4-rc1, booted from RAM.

First by hand on all banks. With a level interrupt armed that matches
the current level of a line, its bit shows up in MIS at 0x30 and the
GIC sees the bank's interrupt pending. Banks 0 to 3 are GIC SPI 14 to
17, one interrupt per bank. Writing the bit to IC at 0x34 clears both.
Banks 4 and 5 read as zero and ignore writes, so they do not seem to
exist on this chip.

Then I ported the irq_chip part of gpio-zx.c onto the gpio-generic
based driver, as an immutable irq_chip with the interrupt optional in
the binding. With gpio-keys on interrupts instead of polling, the WPS
and LED buttons on bank 0 and the Wi-Fi button on bank 3 each gave one
press and one release event.

That will be in the GPIO series after the base series, so the next
version of the GPIO driver keeps gpio-generic and adds the interrupts
on top.

Best regards,
Navid

