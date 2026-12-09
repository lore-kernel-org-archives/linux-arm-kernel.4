Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 199EE606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 14:08:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Pz5Vwg19;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=bjWWOCGE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sFKDv5AQ61tPfcayM4poou0VtoftKBrcMdcKQoa7RQ0=; b=Pz5Vwg19aX2+tgFIC1DFJcJWxs
	apyg2gOE5gpqt6eIdIUkircUI4ghL4v0ezHP4r8KrJ8g7wNlMFAHSF2BzEFpqaSZDBrDapQwSI5y7
	ljhc1ADP0wxTRCaE1QYRPUOGmfsQUELgGqyrGRyIRnbhb8+F7+bB687ERvVNGE7OZVyTVTK3s5H7O
	dgCmqdVaJ69V4UclzLKNe+gJ1fpWWVkTbH5sogFukiFWhLM2CQReBdpgkTFFj+Au4qNv3Pi/TRLET
	hg2YW3Cqm1vnaJUs8rLQ419vOH1zq/HlOEVI0ywLO+6yMQRNXXwmPcwJqJ4fDPWm5whMVB6SAbih6
	W7gC3fCw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIKv-0000000CDSa-0tuq;
	Wed, 09 Dec 2026 14:08:01 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbIKs-0000000CDRs-3lpf
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 14:08:00 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 809B41476;
	Wed,  9 Dec 2026 06:07:53 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id D61AB3F7B4;
	Wed,  9 Dec 2026 06:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796825276; bh=j0YOnN5kwU4jQfArExN04i6y1xr8JZpBvf425FT2VKA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=bjWWOCGERS8NyD/fQC0e57vvgbicNjlNOiamaY2/SdOsZCtE70pvcTrTgH9ubE0og
	 SGe8zVnCGja4GNdfz6A6OCq5O4vFLrH92tVcfZJrnlaf70C3R39TPD3LT+52ZT0fo2
	 d5UycoV8JD7kwbXVAEUQ9A0mjGMas/T9Swaujtfw=
Date: Wed, 9 Dec 2026 14:07:44 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: jbuck2005@gmail.com
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	James Buck <jbuck2005+linux@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH v2] firmware: arm_scmi: sensors: Reject SENSOR_CONFIG_SET
 before protocol v2.0
Message-ID: <axlgsK6X16MeeuQQ@pluto>
References: <20261209-scmi-cfg-v2-v2-1-f753098854c3@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209-scmi-cfg-v2-v2-1-f753098854c3@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_060759_001361_639119F0 
X-CRM114-Status: UNSURE (   8.20  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -4.4 (----)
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
X-Spam-Status: No, score=-11.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 09, 2026 at 08:50:38AM -0500, James Buck via B4 Relay wrote:
> From: James Buck <jbuck2005+linux@gmail.com>
> 
> SENSOR_CONFIG_SET was introduced in version 2.0 of the SCMI sensor
> protocol, but scmi_sensor_config_set() sends it whatever version the
> platform reports. A platform that implements an older version fails
> the request with whatever error its firmware picks, and callers cannot
> tell that apart from a real failure to configure a sensor.

Thanks James for the quick rework.

LGTM.
Reviewed-by: Cristian Marussi <cristian.marussi@arm.com>

Thanks,
Cristian

