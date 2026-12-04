Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63D02606A322
	for <linux-arm-kernel@archiver.kernel.org>; Fri,  4 Dec 2026 13:38:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0swJQBeP;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=BW0dRSZj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Type:MIME-Version:
	Message-ID:Date:References:In-Reply-To:Subject:Cc:To:From:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=b+/QZCymE+hHtEzAkpL/gNqsi5AsmJ+dQwfunKv9TG0=; b=0swJQBeP2UGALomXtMnUxU0T79
	pHsy2d4AFmkAQRNDNWu6ZCTg+6ZbmRXg/NzEzUgZywM7qrVwfY+ZY7HZslOOn8Do/KLk7zI1KwZ5E
	MoCugeZsXYQUXA81MCyUDxj+7J53allqxHDYF3mvhOASQ3Epao0WM9edr7vrQaLwK0qr6ftaDu33C
	patpAHh+hPT0OM4vRcubHjcRfGk9CZDU3DZ8/uXFMX/v/vEtUgJsqV4KtxWjxn2cEkzY4zJ18FxLM
	ziZczJQlWihRtfb4zAgukc8yXtxau3A0ZtFtQjMDChbEqDoF6BDXEThiDtfpRBUd3ma36jZSjeSyJ
	E+jF7D6Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTUW-00000000Qks-0XiG;
	Fri, 04 Dec 2026 13:38:24 +0000
Received: from sendmail.purelymail.com ([34.202.193.197])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZTUL-00000000Qjz-3MlH
	for linux-arm-kernel@lists.infradead.org;
	Fri, 04 Dec 2026 13:38:21 +0000
DKIM-Signature: a=rsa-sha256; b=BW0dRSZjcdjgXgO9SY0AXxPAGarJSjhE96GBEIcI4vPZ52C41x/6kcyMZ4/6SDr0MJRQek4/KeaVSwBMKTztOvn5BCHue+uwfuFevZxUVIydfAQ3qO/PJLpWtj2s+D/muSkeJQqdBOixVqGncfVlFIevLxNwpFAFG0K69/rQLnW3l4Pr84tk/ahi6B3RAah0e8j3YP3nhdDcNLbDclrFLis0PGvDTrEFRLUax5UeRCbhgcFq4siGSQXPPkplyvPb02pR2TjoVi7oRN3OHpslVn23MMQ6pyF/mSN5PRmVo4Q2/dxCgdK7sbr27Qbx0FUGrOcsLeveltgO6dSTznKYOw==; s=purelymail1; d=purelymail.com; v=1; bh=1rvMl70vs1C2msUML7bBihImtzBNRotk4kC/gwF4vOc=; h=Feedback-ID:Received:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 21632:4007:null:purelymail
X-Pm-Original-To: linux-arm-kernel@lists.infradead.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1262002121;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Fri, 04 Dec 2026 13:38:00 +0000 (UTC)
Received: from peko by dell.be.48ers.dk with local (Exim 4.98.2)
	(envelope-from <peter@korsgaard.com>)
	id 1xZTU7-00000009MCA-0GiB;
	Fri, 04 Dec 2026 14:37:59 +0100
From: Peter Korsgaard <peter@korsgaard.com>
To: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>
Cc: <robh@kernel.org>,  <krzk+dt@kernel.org>,  <conor+dt@kernel.org>,
  <michal.simek@amd.com>,  <arnd@arndb.de>,  <gregkh@linuxfoundation.org>,
  <Aravind.Thokala@amd.com>,  <devicetree@vger.kernel.org>,
  <linux-arm-kernel@lists.infradead.org>,  <linux-kernel@vger.kernel.org>,
  <git@amd.com>
Subject: Re: [PATCH 1/2] char: xilinx_hwicap: remove the driver
In-Reply-To: <20261201101002.336643-2-radhey.shyam.pandey@amd.com> (Radhey
	Shyam Pandey's message of "Tue, 1 Dec 2026 15:40:01 +0530")
References: <20261201101002.336643-1-radhey.shyam.pandey@amd.com>
	<20261201101002.336643-2-radhey.shyam.pandey@amd.com>
Date: Fri, 04 Dec 2026 14:37:59 +0100
Message-ID: <874ictkvyg.fsf@dell.be.48ers.dk>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_053813_962465_AE6C3454 
X-CRM114-Status: GOOD (  10.47  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

>>>>> "Radhey" == Radhey Shyam Pandey <radhey.shyam.pandey@amd.com> writes:

 > The Xilinx HWICAP driver provides access to the Internal Configuration
 > Access Port of Virtex-II Pro, Virtex-4 and Virtex-5 FPGAs through the
 > opb_hwicap and xps_hwicap soft IP cores.

 > These IP cores rely on Xilinx Platform Studio (XPS) and the ISE Design
 > Suite, both of which were discontinued by Xilinx years ago. Furthermore,
 > modern AMD toolchains (Vivado Design Suite and Vitis) provide no support
 > for the legacy OPB and PLB (Processor Local Bus) architectures used by
 > these cores. As a result, no new hardware designs can be built using
 > this IP.

 > Nothing in the upstream tree carries the "xlnx,opb-hwicap-1.00.b" or
 > "xlnx,xps-hwicap-1.00.a" compatible strings, and the driver depends on
 > MICROBLAZE, so it has had no users outside those discontinued designs.

 > Given the complete obsolescence of the supporting hardware development
 > tools and the lack of upstream users, remove the dead driver.

 > Signed-off-by: Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>

Makes sense.

Acked-by: Peter Korsgaard <peter@korsgaard.com>

-- 
Bye, Peter Korsgaard

