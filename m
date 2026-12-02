Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF58606A68E
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  2 Dec 2026 10:11:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GP/85a2h;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=euU4yOhZ;
	dkim=pass (2048-bit key, unprotected) header.d=sang-engineering.com header.i=@sang-engineering.com header.a=rsa-sha256 header.s=k1 header.b=azSLxqU/
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2VFdweTKW/wfRsuxuLfGcqhbIDaCVNr+VXl3bYUYHfQ=; b=GP/85a2hrz4Odrl8iyuZ6L60zI
	1zpRnNXGImF5SEQ2i14FYmqeff1azlmb4X+O0rw3s5I1qi4iiwZKOwJJXhL81Oej+PSohQ6M8Rocg
	lAhdPcx5AM7GPh/E/0IsBEA6DJl0x9DyCSM1arVfedGbA9eUarY7C5f/uBFuYoBH3fiJxhUZQgglr
	A4uJvJGGeWyiqctowuDIbxtF7ZqU+nE3UtWrpTEzjN/7Mciv5gmqJqd2px2MyO91T6C6Jb1rm8cvZ
	hyQ8b5CA8JjUgUa5FJQdp4BWzac7wNWbGn8RYXS88c+YKBx0oy329G09iHrjOvbi8TD1DxQTxoZjA
	e1Jq1RHg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIj-0000000B4hB-1564;
	Wed, 02 Dec 2026 10:11:01 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhIh-0000000B4cG-0egk
	for linux-arm-kernel@bombadil.infradead.org;
	Wed, 02 Dec 2026 10:10:59 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=2VFdweTKW/wfRsuxuLfGcqhbIDaCVNr+VXl3bYUYHfQ=; b=euU4yOhZUkkA3eLnYx2JjRLAhU
	ZRlGEK6b12+NnqDw6yiZpGOSS68KRej8AwgvTjY9xoDK9bUn9RsaocuvvpzYJWkDO28JQnZXpwORL
	DLAD57swgnwsXBsEGfA91TojYMcb/UGYUoH+DQWvSRfjW6Mh70fV+CiJMhP+fDAJx4PwStnyQEqw4
	5osB2EATM9/bs2bztmYJ29uSclitXV0G1VUySBOlOtvC8IvZiAxruaPL8ZhzFbBZIF5eMOAxepQUf
	jCEThhE2AwwJqtKZDvbyd6Mz31cS5Noghb/rK+SO0OoDulpQ9VBG8KL6UPUiVB0X4HV2i3bKxTIoK
	AMsEX+Tw==;
Received: from zeus03.de ([194.117.254.33] helo=mail.zeus03.de)
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhId-00000006V17-3y0T
	for linux-arm-kernel@lists.infradead.org;
	Wed, 02 Dec 2026 10:10:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	sang-engineering.com; h=date:from:to:cc:subject:message-id
	:references:mime-version:content-type:in-reply-to; s=k1; bh=2VFd
	weTKW/wfRsuxuLfGcqhbIDaCVNr+VXl3bYUYHfQ=; b=azSLxqU/6EHQMaKnVUyU
	bhNkJRhykqhAzD1uj8a7MccQlagc3R8wytSvJIPtuJM3c7k6OH/1RMx+FCZTocPZ
	RbtRRea4NlG+V7CswzzaQIz2qGKmrTm4sIP5/kKUc9PjUMOwfP+Z9jxktivxJBIj
	dAY+9cpb+pIQxqVHxN9/6NJu5PwAEds3J/aP1tiy2wYLx8mdAn06XiqVxm/7COOX
	8k/kI6FQtvVmDT8wmCSfsaZqhXZQZg4kGV6GWVsRj2c1z6qcySRfwXwn3CXkrG8T
	l8JSUuPqRSDhLWqeskBOU3qBwvSjSdYDbO/ZKLmmiegPsXntVS9UAXFgU566aiGZ
	7g==
Received: (qmail 697365 invoked from network); 2 Dec 2026 11:08:46 +0100
Received: by mail.zeus03.de with ESMTPSA (TLS_AES_256_GCM_SHA384 encrypted, authenticated); 2 Dec 2026 11:08:46 +0100
X-UD-Smtp-Session: l3s3148p1@jsga1KNh7NMujnvT
Date: Wed, 2 Dec 2026 11:08:46 +0100
From: Wolfram Sang <wsa+renesas@sang-engineering.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>
Cc: Geert Uytterhoeven <geert@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Ulf Hansson <ulfh@kernel.org>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Marek Vasut <marek.vasut+renesas@mailbox.org>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Kevin Hilman <khilman@baylibre.com>, Vinod Koul <vkoul@kernel.org>,
	Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
	Laurent Pinchart <laurent.pinchart+renesas@ideasonboard.com>,
	Paul Elder <paul.elder+renesas@ideasonboard.com>,
	=?utf-8?Q?Cl=C3=A9ment?= Le Goffic <clegoffic@baylibre.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
	linux-pm@vger.kernel.org, linux-renesas-soc@vger.kernel.org,
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH v7 04/14] clk: renesas: r8a78000: Add clk_hw to clk_map
Message-ID: <aw_uLmb9pTZXpEY8@ninjato>
References: <cover.1796043912.git.geert+renesas@glider.be>
 <2662280c1da8bef86018c4ea2663ddf5b14f1639.1796043912.git.geert+renesas@glider.be>
 <aw_nCRWgQnS4_RDX@ninjato>
 <1a408154-72f5-4b1c-b0b9-fbe1ae618e1f@app.fastmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1a408154-72f5-4b1c-b0b9-fbe1ae618e1f@app.fastmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_101056_062681_DC949A62 
X-CRM114-Status: UNSURE (   6.61  )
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


> Do we really need r8a78000_cpg_-prefixex (yes, including _cpg to be
> consisten) for each and every local symbol?

I would probably do it. But it is your driver, so you decide where the
boundary is. Just wanted to mention it.


