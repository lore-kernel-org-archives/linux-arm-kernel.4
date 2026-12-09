Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02C28606A31D
	for <linux-arm-kernel@archiver.kernel.org>; Wed,  9 Dec 2026 09:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rCGgKMWM;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Vd16eURb
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=p2H3tDHexJj2zsyMupsYUmIyVzzi0CjSnz7hvmauk34=; b=rCGgKMWMKLv2VdJPcvE8RBihJI
	jR2J5O2huXyPeoMI1UP8/PvReu/vViXif7ivUJx95B3joUCdTienc040YwusuY77c7/aL/WfLWW5W
	l2HkLI65av8MekLo2LzgJJc5FBozrFnaUQJOOrGtzNI9tsDSsTc3m2XosWuXAHxit+Hexhr4srJYV
	Up0TBNw57cegEf6ZUDQWfIrHKGRL1U1IsX9vvPbngzI0s5ADLhQlduJDnYvzJnEDmQgvY+t39R4u+
	xJJXkmYHcbNSWcPd09trM3bcN/a6uZPRtIYTlLrOGpBNqZPp7y3Xz3F6/Bf+Dej+oTBe0EHsua56P
	Hmvp3Epw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDx4-0000000BNKF-1Bus;
	Wed, 09 Dec 2026 09:27:06 +0000
Received: from foss.arm.com ([217.140.110.172])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDww-0000000BNFv-1aHV
	for linux-arm-kernel@lists.infradead.org;
	Wed, 09 Dec 2026 09:27:05 +0000
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id CBA311476;
	Wed,  9 Dec 2026 01:26:53 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C58363F86F;
	Wed,  9 Dec 2026 01:26:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796808416; bh=qDeICnoY3rNjROKau1D+W8Rt+/Q0w4mltUjTE7J3lh0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=Vd16eURbrY4VRqBOpMKdcfsYkfX0V9A9hA29GghY5v0d08QF9i7XRs909FiYaSBoz
	 DCLto4cHye+9+OiRvlFhlAtk8ysA/yduOMpLYQWHFuGYYz/WCU+Wox9Ly63vA+tAX6
	 RBrYNVVTxDrA2zrUkmMmKksZYoEtttRpw6yvNxHk=
Date: Wed, 9 Dec 2026 09:26:52 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: jbuck2005@gmail.com
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	Guenter Roeck <linux@roeck-us.net>, arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	James Buck <jbuck2005+linux@gmail.com>,
	Marek Vasut <marek.vasut@mailbox.org>, stable@vger.kernel.org
Subject: Re: [PATCH RESEND 2/2] hwmon: (scmi) Keep sensors the platform
 cannot configure
Message-ID: <axke3OytN8WCqg1Q@pluto>
References: <20261208-scmi-cfg-v1-0-d5c3308f348d@gmail.com>
 <20261208-scmi-cfg-v1-2-d5c3308f348d@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208-scmi-cfg-v1-2-d5c3308f348d@gmail.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_012659_158370_B8998726 
X-CRM114-Status: GOOD (  11.34  )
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

On Tue, Dec 08, 2026 at 03:26:53PM -0500, James Buck via B4 Relay wrote:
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


LGTM.
Reviewed-by: Cristian Marussi <cristian.marussi@arm.com>

Thanks,
Cristian

