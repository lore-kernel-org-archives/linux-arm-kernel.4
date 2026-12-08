Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1025F606A684
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 21:34:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=XvXc8MCf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=FzCSkDIw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=wJJMKC1pPkXR+/lv8nMbI4vxzTUejpi3OcgAO4WkGwY=; b=XvXc8MCfCvc9CgS/5SMXUah7my
	3/s4hf44CBpTdVq5adsov98tpXiN1px6V+Y3jVoIIFD16VLEmfSN/wwgqOQyTOrN5sXYEhBT1BCjH
	sccXiv7pr1RtFT/Rh2bGT5KMDT1JUadmBxvnrb6msVuUCbv9ddiARUlNmfr0oHHUcO/bxQJj9r3lP
	w3Z8TNtrzijfPE2ddw00oa/8bqlaWrYnb7cZE0j+D745pD5HgdVuE/arD6XTsImF0pzbDmF7Yxt+T
	bTqrN9emsJs0jFSV/eoqec0M2OnnwgFsFFM3zCkxwcC/XrnrcI29CWT/2m5UAFiMAZHJGRwdG5YV4
	nF7D3neQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2pU-0000000AQdG-38b8;
	Tue, 08 Dec 2026 21:34:32 +0000
Received: from omta36.uswest2.a.cloudfilter.net ([35.89.44.35])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2pI-0000000AQaH-0CtP
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 21:34:21 +0000
Received: from eig-obgw-5006b.ext.cloudfilter.net ([10.0.29.217])
	by cmsmtp with ESMTPS
	id ab1wxKHfRX1kwb2pGxskro; Tue, 08 Dec 2026 21:34:18 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id b2pFxIkpuZHbub2pGxTJRR; Tue, 08 Dec 2026 21:34:18 +0000
X-Authority-Analysis: v=2.4 cv=ML1gmNZl c=1 sm=1 tr=0 ts=6b1877da
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=VwQbUJbxAAAA:8 a=JKehuDfFQZTrFoS_TUgA:9 a=CjuIK1q_8ugA:10
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=wJJMKC1pPkXR+/lv8nMbI4vxzTUejpi3OcgAO4WkGwY=; b=FzCSkDIwpwuv7BfhNg5hfwWEml
	CD2hJy+S4hAY4ZAcqd1KdBLWqH8Jk4CodI/O3F96JQP4Dd+eKHEjUD9nXh7ZI2NuhddsdG/zsE7/M
	luPn2WH4I7H7Vk+UTRM/tBPfds3gVHDSLJs4kraAJGPCYgFDPoO4ZE5bANtfVSmb5tON4J5XL45SO
	fTlhl2BDkqvw1hCjlKutNe0vUCBOJJg6e6mv3IupgeEkVv0rUpvEGDsD3Ku82clPUGovH7Xng2LTf
	jIlO4ETSPOVYQLjJELoTG5i2PX89JNXA6Vw/BIyWYrRlk0FnHqlW72sywBlStZhY9VAKnrnoZqPvb
	LLJydmbA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:47056 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xb2pF-00000002uaD-2L4I;
	Wed, 09 Dec 2026 03:04:17 +0530
Date: Tue, 8 Dec 2026 13:34:16 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: James Buck <jbuck2005@gmail.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org,
	James Buck <jbuck2005+linux@gmail.com>, stable@vger.kernel.org
Subject: Re: [PATCH RESEND 1/2] firmware: arm_scmi: sensors: Report a missing
 SENSOR_CONFIG_SET
Message-ID: <d7bd656f-6635-4be1-9531-f42a4520bfbc@roeck-us.net>
References: <20261208-scmi-cfg-v1-0-d5c3308f348d@gmail.com>
 <20261208-scmi-cfg-v1-1-d5c3308f348d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-scmi-cfg-v1-1-d5c3308f348d@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - lists.infradead.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xb2pF-00000002uaD-2L4I
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:47056
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 11
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfCO1OzPsBHvMSZmu45QcQADarQ1EoWH/A5JqMsdfbQAedqzWMkqqgAnVaikyd2ppcbIKlGFWFT+BVJd2vb/l0gDlczC1x2g4vbyI7T+1WOHqzNorjVh2
 vfIH81YM/3FWQAwp/GV/NeIprVNKFVIadP6cqq0nDPF9JZL5GdZP10VpeCKRENiNrkeGVzbpqo55wn1dzgmurqIiwVw+dNbLQu5kYT3fqtc858jnsuIKRzlg
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_133420_886156_749CAA07 
X-CRM114-Status: UNSURE (   8.73  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -0.1 (/)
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
X-Spam-Status: No, score=-9.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 08, 2026 at 03:26:52PM -0500, James Buck wrote:
> From: James Buck <jbuck2005+linux@gmail.com>
> 
> SENSOR_CONFIG_SET was added in version 2.0 of the SCMI sensor
> protocol. Platforms that implement an older version of the protocol,
> or leave the command out, still get the request from
> scmi_sensor_config_set() and fail it with whatever error their
> firmware picks. Callers cannot tell that apart from a real failure to
> configure a sensor.
> 
> That matters since scmi-hwmon started to enable every sensor with
> SENSOR_CONFIG_SET at probe and to drop the ones where that fails: on
> such a platform it now drops all of them.
> 
> Ask the platform once, with PROTOCOL_MESSAGE_ATTRIBUTES, whether it
> implements SENSOR_CONFIG_SET, and return -EOPNOTSUPP from
> scmi_sensor_config_set() without sending anything when it does not.
> 
> Fixes: 72804d1631b3 ("hwmon: (scmi) Enable sensors to assure they can be read")
> Cc: stable@vger.kernel.org
> Signed-off-by: James Buck <jbuck2005+linux@gmail.com>

Applied.

Thanks,
Guenter

