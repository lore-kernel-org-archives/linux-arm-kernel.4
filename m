Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B326C606A333
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 21:35:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PCF95I23;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=41G7JvWc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8gk8KXGdoRbE8cZfAWEktWSYbSOvkwHr4EfZIWuR8ls=; b=PCF95I23Y0O9Vtq9zWIYU4fYPc
	YnHJzlYBOItTtiZpCNaBYIFYC22IH3XfocI8ksymhc93nzL+JxmkhTXS3sbOYZUQC5wOC5h7YBz3l
	/Q8SEuxMEds7ntvdg7g8nTUv9aXyvj54u63RljrBrl5WShGBM9vag5u53nCPKsfzD7y6x0m9fkRWu
	7jwMmM6RqbSCk/8wsLuJ/fI8LA21O6gB2nq10jY/nwIYAL/cxdMwQuK2gjYOczd3VODEF7FNqYILn
	dVaxKY3bicXUufAO2Y6i3wUDJOrhSmU4/ath7RoxuByx3WFTQ0+z7A/D7dYeubM93ZP39di9uVGkG
	gcTMIPBA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2q7-0000000AQlf-3gx6;
	Tue, 08 Dec 2026 21:35:11 +0000
Received: from omta34.uswest2.a.cloudfilter.net ([35.89.44.33])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xb2q6-0000000AQky-1ve4
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 21:35:11 +0000
Received: from eig-obgw-5004b.ext.cloudfilter.net ([10.0.29.208])
	by cmsmtp with ESMTPS
	id av2ixdH0DAR1ib2q4xg3cv; Tue, 08 Dec 2026 21:35:08 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id b2q3xAHgXDPUgb2q4x2nuf; Tue, 08 Dec 2026 21:35:08 +0000
X-Authority-Analysis: v=2.4 cv=LeQ86ifi c=1 sm=1 tr=0 ts=6b18780c
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=pGLkceISAAAA:8
 a=b3CbU_ItAAAA:8 a=VwQbUJbxAAAA:8 a=xv-ZlEMVEHEm6VHCMx0A:9 a=CjuIK1q_8ugA:10
 a=Rv2g8BkzVjQTVhhssdqe:22 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=8gk8KXGdoRbE8cZfAWEktWSYbSOvkwHr4EfZIWuR8ls=; b=41G7JvWc00UaB0wY2IPvNeNWbl
	W1DkfVM/de58Z9AC3wBSsBR4xsoqSunGi9gA90ExSNIR5vj23nV+uOQE7TUTuo+2ttdyjakRK2b3c
	S2xQgRJjt+uD83Vo2GL2pbLtn5bfHiwv51gylAS05EO7R4XlUKxKA7v+/aNICeN/iLYq/OpKIfgq7
	X04M5jI8YjJbrKWZVGutIksqaRi0M/+QQ4sXUKiSZemAWNUZXh2Z+4KmzmPMLte9Bb2k9fr8io5rE
	971YadOZQJ12BVKlzT7x8XMW5wMfnvOf1czt7JfLpggdUyXJIxj5jgayqtPUOyCO6M97UvZnj8FRT
	HseTgzKQ==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:39426 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xb2q3-00000002upe-0ECv;
	Wed, 09 Dec 2026 03:05:07 +0530
Date: Tue, 8 Dec 2026 13:35:06 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: James Buck <jbuck2005@gmail.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org,
	James Buck <jbuck2005+linux@gmail.com>,
	Marek Vasut <marek.vasut@mailbox.org>, stable@vger.kernel.org
Subject: Re: [PATCH RESEND 2/2] hwmon: (scmi) Keep sensors the platform
 cannot configure
Message-ID: <f24c2b0a-2623-47a7-8806-579e73332645@roeck-us.net>
References: <20261208-scmi-cfg-v1-0-d5c3308f348d@gmail.com>
 <20261208-scmi-cfg-v1-2-d5c3308f348d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-scmi-cfg-v1-2-d5c3308f348d@gmail.com>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - lists.infradead.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xb2q3-00000002upe-0ECv
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:39426
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 21
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfM5PolIGPMF7Y/l1hF4h8kO7IvGlaUsgCFKF2saPhNJp//MRchmlZh4mlowVBNqrKtxkFDlAP1BkYvzSRWBYuPY+h8EUIzE2O1VUL29/IARjLWND9IuL
 PqxCZ3bmA76JNUvlL64cucp1AR2Nu6sBEhOOICdI8y7PxCv1ldh3/epS4fIHtjeanX/EouDmWWS+JsRySz+5KutHrdeuhocb3QqmbzykZbwIqh6eOWh/Jbkh
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_133510_520508_7FB34774 
X-CRM114-Status: UNSURE (   8.49  )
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

On Tue, Dec 08, 2026 at 03:26:53PM -0500, James Buck wrote:
> From: James Buck <jbuck2005+linux@gmail.com>
> 
> Since commit 72804d1631b3 ("hwmon: (scmi) Enable sensors to assure they
> can be read") the driver enables every sensor with SENSOR_CONFIG_SET
> and leaves out the ones where that fails. Since commit 68af85b730f9
> ("hwmon: (scmi) Configure sensors before exposing channels") that
> covers the hwmon channels too, not only the thermal zones.
> 
> Platforms that do not implement SENSOR_CONFIG_SET fail the request for
> every sensor, so they lose all of their hwmon channels and thermal
> zones, although the sensors read fine. The CIX Sky1 firmware on my
> Orange Pi 6 is one of them: every sensor logs "Error enabling sensor
> ... err=-2" and no scmi_sensors channel or thermal zone is left.
> 
> The SCMI sensor protocol now reports a missing SENSOR_CONFIG_SET as
> -EOPNOTSUPP. Keep the sensor in that case: the agent cannot change its
> state, so it stays as the platform set it up, as it did before the
> driver started to enable sensors.
> 
> Fixes: 72804d1631b3 ("hwmon: (scmi) Enable sensors to assure they can be read")
> Cc: Marek Vasut <marek.vasut@mailbox.org>
> Cc: stable@vger.kernel.org
> Signed-off-by: James Buck <jbuck2005+linux@gmail.com>

Applied.

Thanks,
Guenter

