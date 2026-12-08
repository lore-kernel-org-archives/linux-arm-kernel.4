Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81291606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 18:11:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3jraBI7b;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WEgwTluC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-Type:
	Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=NXxas2puShyRC5cLcNXs1HhblJuFeee3PLdc0KlOwME=; b=3jraBI7bpDhVOzErADF507ptlg
	GalDn64eb3JJnTG+9h5rOJuew71yeLJIyR+liZe8klEhdhBDh2xUEi7zobPhGOUd89eO7ZBmpTKQN
	O6FE7QCnar8qDTtpufM4y4mzhHAW3eHyGpRB8W3EyZ1vc35G5mNBLh5jtZFdXEszAi7CL4WnztrJC
	/Q+qyt34jyzmmbowQYAm7vU/e1Lnqhs80WJHb/LIipJg/MBDUXR7+0xEmU+XdaV8B5H9ZElPeVCnb
	5jgBtsF7pJMhivGH6D7pgSdeA43KXHyEYh5iJnrA/3SoOL1iEceUi7zu2ubBj2EflLdeuwqYq/xmz
	Hrzd24RQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazeR-00000009w0s-02qP;
	Tue, 08 Dec 2026 18:10:55 +0000
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazeF-00000009vuc-1lGF
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 18:10:51 +0000
Received: by mail-wm1-x32c.google.com with SMTP id 5b1f17b1804b1-4bb6886d30aso28395e9.3
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 10:10:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796753439; x=1797358239; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=NXxas2puShyRC5cLcNXs1HhblJuFeee3PLdc0KlOwME=;
        b=WEgwTluCxWklYuN8DpNR46533UiQ1ZfB2d1cQVWTiv+GuwYFbDGgtF91BvZjslwAZl
         0kHvDpb9yEwgGMew9kjuZa3kAsabmgSis5tRnQA5ZGZQeyDt2/tyqUdswD0S0NEPbb0I
         q4i5J36bafE5ZkEbSnCKbfgGcQEjmjOTdq+OHkM9uhhusj4mU21xrNoxUlZ8BwXS9qjn
         aKWYsrlTz98qYAuEvZcBRyQHpg/T5GwmALlvcLrwsCxjq6ZyFEQrjTpoZxJ+NevcN9Ll
         b1r0OzzdPqtPfYuLafp+P4PndbkNgPzsnPPZqsZI2Cdy6AFOJplt48InSv5rANb+YOFU
         J+Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796753439; x=1797358239;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NXxas2puShyRC5cLcNXs1HhblJuFeee3PLdc0KlOwME=;
        b=hg/hosrUSw9WdiD6MokWq8+m0ol12PZu/vdwh70Fh1haNou6pajqAsSZnadSAzAnKF
         UwBQEG/OGlDNMIpLpLjQfQUhJE5MIXdWWyO7AbUshC3u2erLjp86BlB3n0jOcgDa+FN+
         rYq+/vXbODf0UG53ggadb4l3V9kf20DOwWUtbhp6MxvG1ZLwZQoIQEBfFT6pqXQuk+Vl
         AVzjqijZVmJrcYy/1mDJn+Wb+aEK0mI3KwRuCkNM7RblYrRwzN4eJN2P4ChQhTS0vE99
         +2JO7/zreLw/vD68au99XzjWAqm2V2a71PiJOyVqygzlDVKG5JGsz7f0G0rjBwS8BX6w
         dUlw==
X-Forwarded-Encrypted: i=1; AL+hErH2V7iAfVMIXSLxaPHax821yK2Ddf+YBZM0yFmEoWqJJz/CCqNWx+uzc+6IahOJZoH+Yh9JgNN23kNOiq4nQLlC@lists.infradead.org
X-Gm-Message-State: APuU4Z8ZbvG7IqIjPyS3bfH14pkP4tWY/8uuxla5R5eQu67wQFYYxRyt
	/wqgDJ1MPKIq6lxhSvrFuCkAF9xmn4txB9J1BUlFRiBR5RQPSwGv+Xte
X-Gm-Gg: AZFdTZeqGeMx8V/cWPcs17LwR6+ElLAnaE5uhmClc+PgONfXHDBfkkQJrG45SusRR1o
	uYWyGs2DFFONVxyV+UTZV5CfUwiiqhuXl3JcUjdXpeCOgPdO0UF8eaOiclEj3Le7jsUFz6qIhmG
	sdr7XKbrWpXuNUiqDd1dNPrcZom1Ux+K6wbsxaJwE6n22stmPqJzMzzLtnaIRGQQ3pa6a4oXCv/
	ycyYqAMvJCUR8HKl9da29eMwwO2d5GEHv+r16TaHXvzUygcq4619kgNj5sXg+/hGndHOZhg/Gx6
	zzjU6u8bRn7S7qZaaxJ9hz5TulCnu0w8JIEkiJlUJmRs48AIUO8L+Opn2CT825R71Fge8YOO+FU
	OFJ9mM/uuLpJoT3j7aHt9IHHCkNP/Hwrm70u8msvAhbe9EqbolYuRwq2HjxkWs7Fy4ez+a18Caw
	by1BFrbjZkbGoc1ohcdjazcs/9qOVqNQ0kjSnXb37lTEbeMr77xfH/5U0j+XfjI/y1q0QzKawTC
	+q8WTYaWsHkEoyIA64uODU4s5zXsVjbB1tKxTybiuq1RUSUBmi7GCxqMIVApuwNSVglbgpe/JGP
	xN3j5lHVNetU4B5+arhM4Soy9SOTrjenGdU=
X-Received: by 2002:a05:600c:8116:b0:4bb:e5d9:d50 with SMTP id 5b1f17b1804b1-4bc0ed39842mr2871125e9.27.1796753438878;
        Tue, 08 Dec 2026 10:10:38 -0800 (PST)
Received: from deb05.proceq.com ([213.160.61.66])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ecb97a8sm2446845e9.12.2026.12.08.10.10.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:10:37 -0800 (PST)
From: Mehmet Fide <mehmet.fide@gmail.com>
To: Andi Shyti <andi.shyti@kernel.org>,
	Oleksij Rempel <o.rempel@pengutronix.de>
Cc: Pengutronix Kernel Team <kernel@pengutronix.de>,
	Frank Li <Frank.Li@nxp.com>,
	Sascha Hauer <s.hauer@pengutronix.de>,
	Fabio Estevam <festevam@gmail.com>,
	Stefan Eichenberger <eichest@gmail.com>,
	Yao Yuan <yao.yuan@freescale.com>,
	Wolfram Sang <wsa@kernel.org>,
	linux-i2c@vger.kernel.org,
	imx@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org,
	mehmet.fide@screeningeagle.com
Subject: [PATCH v4 0/4] i2c: imx: fixes for a DMA write that is not acknowledged
Date: Tue,  8 Dec 2026 19:10:32 +0100
Message-ID: <20261208181036.1795541-1-mehmet.fide@gmail.com>
X-Mailer: git-send-email 2.56.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_101046_636071_E0332132 
X-CRM114-Status: UNSURE (   8.55  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mehmet Fide <mehmet.fide@screeningeagle.com>

A DMA write to an address that does not answer leaves the interrupt
status behind (patch 1) and its buffer mapped (patches 2 and 3), and it
fails with -ETIMEDOUT after DMA_TIMEOUT instead of -ENXIO (patch 4).

Tested on a Colibri VF50, also with threadirqs: 500 NACKed DMA writes
all failed with -ENXIO within 25 ms and every following read was right;
without the series 124 of 200 writes timed out and 163 reads failed.

Changes in v4:
- 4/4: end the wait only while I2CR_DMAEN is set (Sashiko)
- 2/4: no Cc stable (Frank)

Changes in v3:
- 2/3 split into 2/4 and 3/4 (Frank)

Changes in v2:
- 2/3: new, unmap the buffer of a terminated transfer (Sashiko)
- 3/3: check the acknowledge of the last DMA byte (Sashiko)

v3: https://lore.kernel.org/linux-i2c/20261207172344.3616028-1-mehmet.fide@gmail.com/
v2: https://lore.kernel.org/linux-i2c/20261119134225.265242-1-mehmet.fide@gmail.com/
v1: https://lore.kernel.org/linux-i2c/20261113073250.1037215-1-mehmet.fide@gmail.com/

Mehmet Fide (4):
  i2c: imx: do not carry the interrupt status over to the next transfer
  i2c: imx: wait for a DMA transfer in one helper
  i2c: imx: unmap the DMA buffer when a transfer is terminated
  i2c: imx: return -ENXIO at once when a DMA write is not acknowledged

 drivers/i2c/busses/i2c-imx.c | 57 +++++++++++++++++++++++-------------
 1 file changed, 37 insertions(+), 20 deletions(-)


base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.56.0


