Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 241E2606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 18:03:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LBYV+Fos;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RlxDHXo7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	Content-Type:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:
	To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=mOzec7Y/3G6ev9EE6Uifko6RDIeaHGs5wFu7q/+vY9s=; b=LBYV+Fos5EWTe6
	k2wANJEk38cFEVVokGEeX70sNhPLNBdyIl+mM5cw6S3GuHM2i6nieUlyFc6bhlLbPBUNnIa82oDUY
	gSEj43UpFgdjE1X/i4RD5aR0/G/SAKM3GDZ2XsHnzqBmS9IiunMd4nDMnoSxCVejbrX+9yFv+EWOm
	pqm7DzyPil+l/bQwKzYbHJ1hIe7Ca1LxnkcS5GxmMDFHTW73dqQu+aaFjythW3T0maFQa591vlnM+
	apQ39SjRI2lF/I496UxWStnjRSn9SD70Ngu+WKbPIQMl9nhz8jbw8wpxK+Zs4Mh3Y40262CXIjcXl
	0uOfPSWZ9sX6gBxuGlmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazWt-00000009v4F-34j2;
	Tue, 08 Dec 2026 18:03:08 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazWm-00000009v3n-1ikH
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 18:03:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id C7D394487F;
	Tue,  8 Dec 2026 18:02:59 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 750261F00A07;
	Tue,  8 Dec 2026 18:02:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796752979;
	bh=mOzec7Y/3G6ev9EE6Uifko6RDIeaHGs5wFu7q/+vY9s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RlxDHXo7LZpV3k/RHINJbV8xDHyf7hdIORB0eyecisWXwRzmbD+cjaRCDcSwnL2Cr
	 bJqKct6yUtmKHJEteTap0werSgtSGeLaa7kP7RJJ4g3nzZ8cY9soW1OIaOdx0iSRwN
	 QZlrwX8GjjEkNGJC5akWJ3kkrmbeEfu+mKZ5+5vP2xSzNqFRhfGeN0KIo2aplPtafN
	 c4GLZ7N781xp4ffwq8fnBPt+QdtFJjvZ8pBcvYD4eZV3GnyIHIv8012eWzkLcxVeYS
	 MUdtriUaPQw61NT9O2+sfQSTkdcxY1IIUUSP7dW97NzMBatlCC4C39boNHznnurxeU
	 2tmX9gzce1xzQ==
From: Danilo Krummrich <dakr@kernel.org>
To: Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	driver-core@lists.linux.dev,
	Geert Uytterhoeven <geert@kernel.org>,
	linux-pm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] driver core: fw_devlink: Print supplier's fwnode for a pending sync_state
Date: Tue,  8 Dec 2026 19:02:55 +0100
Message-ID: <20261208180255.946475-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208131828.68566-1-ulf.hansson@oss.qualcomm.com>
References: <20261208131828.68566-1-ulf.hansson@oss.qualcomm.com>
X-Patch-Reply: applied
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-14.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue,  8 Dec 2026 14:18:28 +0100, Ulf Hansson wrote:
> [PATCH v2] driver core: fw_devlink: Print supplier's fwnode for a pending sync_state

Applied, thanks!

  Branch: driver-core-testing
  Tree:   git://git.kernel.org/pub/scm/linux/kernel/git/driver-core/driver-core.git

[1/1] driver core: fw_devlink: Print supplier's fwnode for a pending sync_state
      commit: 1280931d6d85

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is in the driver-core-testing branch and will be promoted to
driver-core-next after validation.

