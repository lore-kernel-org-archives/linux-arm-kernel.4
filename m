Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B7CC606A693
	for <linux-arm-kernel@archiver.kernel.org>; Tue, 22 Dec 2026 11:44:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Q6Zfxg5r;
	dkim=pass (1024-bit key) header.d=xiaopeng.com header.i=@xiaopeng.com header.a=rsa-sha256 header.s=default header.b=XAM3SXyJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=3iFicPa2i92qJeiCFsUVyNJFf7yn/HRJ91UjUtSApOo=; b=Q6Zfxg5reo5JBl
	/0Yr7a6QpxvUomrVXxw59+094cut0mSbSKlLnf1jsorXYTr4rtKP6DnV3YzPewYGStvXz7pdDYTzj
	MIts0FSxuKNbss60BfHI6+CEgzypM7UIZzHYxqxGKMLb6PWsnM0FF0hF7wIWJcw6+dD242+44hxdZ
	fUSqUyjcGQ5kHQrui03eorqnhuxfDaYGG8erq/BH6gc/JMAd5XPJ6BWImOI9DzfdYJzyhm+YNQLbV
	1Jo16Jb8zImUVle0otzJcVM6JztEY8kcGE2vewSCZT52tXAFNCxLa+iiQH35HMppHtsjGcb6qmXwQ
	XYZLMG1QtmbntLikVt5w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyI4-0000000AZnQ-1Te6;
	Tue, 22 Dec 2026 11:44:24 +0000
Received: from out28-97.mail.aliyun.com ([115.124.28.97])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfyI1-0000000AZmv-1GtT
	for linux-arm-kernel@lists.infradead.org;
	Tue, 22 Dec 2026 11:44:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=xiaopeng.com; s=default;
	t=1797939857; h=From:To:Subject:Date:Message-ID:MIME-Version:Content-Type;
	bh=3iFicPa2i92qJeiCFsUVyNJFf7yn/HRJ91UjUtSApOo=;
	b=XAM3SXyJcSgVmlTbjKrJt0afB/iaORScuwNEjRekA2QXVzC5cXWrX3H2bB7VMjVboVB0ln2LtWGZSHXKUOzm2As/Hf+lX1B/roeFoqXYkt3msBkARN9u79jD8veAkBJ04PHPtNPEAEC81aOnp8ozzQHVQHgtRjLI+pLdiQcdMCk=
X-Alimail-AntiSpam: AC=CONTINUE;BC=0.3136127|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_system_inform|0.081035-0.00255029-0.916415;FP=3879678353535677395|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037033194;MF=liuwb@xiaopeng.com;NM=1;PH=DS;RN=9;RT=9;SR=0;TI=SMTPD_---.kTaLJ-t_1797939853;
Received: from localhost(mailfrom:liuwb@xiaopeng.com fp:SMTPD_---.kTaLJ-t_1797939853 cluster:ay29)
          by smtp.aliyun-inc.com;
          Tue, 22 Dec 2026 19:44:14 +0800
From: Liu Weibin <liuwb@xiaopeng.com>
To: Cristian Marussi <cristian.marussi@arm.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-clk@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] clk: scmi: check the parent indices reported by the firmware
Date: Tue, 22 Dec 2026 19:44:13 +0800
Message-ID: <20261222114413.2700461-1-liuwb@xiaopeng.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <aypWdQx2e5VWV_Za@pluto>
References: <20261222084014.895803-1-liuwb@xiaopeng.com> <aypWdQx2e5VWV_Za@pluto>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_034421_511048_120411F8 
X-CRM114-Status: UNSURE (   4.25  )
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
X-Spam-Status: No, score=-10.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNPARSEABLE_RELAY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Agreed, doing the check in the SCMI clock protocol layer is better. Thanks, I'll leave this patch and follow your fix.

