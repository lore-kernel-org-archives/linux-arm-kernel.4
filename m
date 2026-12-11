Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17595606A331
	for <linux-arm-kernel@archiver.kernel.org>; Fri, 11 Dec 2026 14:46:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yrWPujTi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=ew.tq-group.com header.i=@ew.tq-group.com header.a=rsa-sha256 header.s=default2602 header.b=NMe2L3pq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:
	Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Message-ID:Date
	:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dI0qrnMHEMdiOz2sSoPiOh2JzL8TamiSvd3fpRb7oIg=; b=yrWPujTi58m6GpiHMPuAN11e9x
	Y3cVHYOFwjvedn6hFV0ykXmqb0aa6ryvSVmfz/56nk+BZNR0qjXK+cXQDhAraMsWZaj4R2o5Vx9rh
	VsSdRA+7c/4S6NiSWekZYEUZg5l/wozuD6qWMgFS5ykuohU9MDsqXLMD4ePh0nrPx8aWQiYt+I65K
	9/sfrRmte0o6I7SMN17uArBcsBWKkZgj1tIDEADXq////W1ginwY/jduXXVLkZD6JnJmDw+q03K1u
	5N/VyvmglRNkZUjDA4+7fk8XETpUIjg3WbWFBhHzaQNOvDb0l/plJafzzm+caPDrM0HNe0dcXbR7Y
	AzJ5DntQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1sp-0000000114L-2cYr;
	Fri, 11 Dec 2026 14:46:03 +0000
Received: from www537.your-server.de ([188.40.3.216])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc1sm-0000000113H-3kwB
	for linux-arm-kernel@lists.infradead.org;
	Fri, 11 Dec 2026 14:46:02 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=ew.tq-group.com; s=default2602; h=Content-Type:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=dI0qrnMHEMdiOz2sSoPiOh2JzL8TamiSvd3fpRb7oIg=; b=NMe2L3pqac0OHL7ouOdpsYhIho
	MjSbL+37LJnEr+XevDATak6RayO7xx9wEMlbqHl+My+/Vn5g4Kfka26BgY1KXRA9oJup+awidt1T7
	Ww1zklgyX2d1QyyfXTJcX/+e0Kx8yU3j5uqntsC2Gs1pwasuHDPuLSSNPUFGKyMm8fSdvooe6eAZl
	3eKjK59IzsyPvYkrbLtFKXrLNSXbek6YTu+zwg1VKrwRYvl0l0+NAjsNToHCDjLj1CZReqTAEHgd9
	HoMqpvZ4ixoiUx9wHvdpGrbXI7U8AmBH+Oqsiw9TPFwCAgVElZa1gYX6sLgPUtIcs0GmfLDBweEbX
	tQHqAuug==;
Received: from sslproxy03.your-server.de ([88.198.220.132])
	by www537.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96.2)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xc1sV-000JWd-1U;
	Fri, 11 Dec 2026 15:45:43 +0100
Received: from localhost ([127.0.0.1])
	by sslproxy03.your-server.de with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.96)
	(envelope-from <alexander.stein@ew.tq-group.com>)
	id 1xc1sU-000CgQ-2t;
	Fri, 11 Dec 2026 15:45:42 +0100
From: Alexander Stein <alexander.stein@ew.tq-group.com>
To: Ulf Hansson <ulfh@kernel.org>, Frank Li <Frank.Li@nxp.com>,
 Sascha Hauer <s.hauer@pengutronix.de>,
 Pengutronix Kernel Team <kernel@pengutronix.de>,
 Fabio Estevam <festevam@gmail.com>, linux-arm-kernel@lists.infradead.org
Cc: Vitor Soares <vitor.soares@toradex.com>, linux-pm@vger.kernel.org,
 imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, Lucas Stach <l.stach@pengutronix.de>,
 Advait Dhamorikar <advaitd@mechasystems.com>,
 Marek Vasut <marex@nabladev.com>, Peng Fan <peng.fan@nxp.com>,
 Adam Ford <aford173@gmail.com>, Vitor Soares <ivitro@gmail.com>
Subject: Re: [PATCH v2 0/2] pmdomain: imx: fix suspend/resume order of the blk-ctrl
 virtual devices
Date: Fri, 11 Dec 2026 15:45:41 +0100
Message-ID: <13037825.O9o76ZdvQC@steina-w>
Organization: TQ-Systems GmbH
In-Reply-To: <20261126164058.2373605-4-ivitro@gmail.com>
References: <20261126164058.2373605-4-ivitro@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
X-Virus-Scanned: Clear (ClamAV 1.4.7/28208/Fri Dec 11 07:28:04 2026)
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_064601_040853_1A0A8988 
X-CRM114-Status: UNSURE (   4.05  )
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

=46WIW now:
Tested-by: Alexander Stein <alexander.stein@ew.tq-group.com> # TQMa8MPxL/MB=
a8MPxL

Best regards,
Alexander
=2D-=20
TQ-Systems GmbH | M=C3=BChlstra=C3=9Fe 2, Gut Delling | 82229 Seefeld, Germ=
any
Amtsgericht M=C3=BCnchen, HRB 105018
Gesch=C3=A4ftsf=C3=BChrer: Detlef Schneider, R=C3=BCdiger Stahl, Stefan Sch=
neider
http://www.tq-group.com/



