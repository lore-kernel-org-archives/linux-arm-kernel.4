Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7D2B606A31F
	for <linux-arm-kernel@archiver.kernel.org>; Thu, 31 Dec 2026 16:26:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=V+Cr5Cjt;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VA6vAVXF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sWAtwqZHEV6wIwW5ztx0e91Vf3lbNSmiFoKGfEPq054=; b=V+Cr5Cjtdt9p5+ytrOGmJtNRxy
	LMiKyPHij6sB2V+uq4lyvp7MnwubA4/TPh7tBpNkM58w3kV+nxHL8+P0TKuei6xliEeQOH30+bNVu
	qtP695SJ+djpzkiM6J43mDIrpfmoq3xD9Y2x4XYnHHjG7fUUjaCe/qploPtIcFedPejDcV2v21PgQ
	3HTSK1juwTOHwKX5t+SJAURBDXTbIYFD+lGQ7VDI44Jf4qfCN1wEEqj9lN2/hoLKjgfRFCqslrdfS
	LszHzO7/3F4EVTqhHTAWf+DURNJo4/Tpx9XdX5GS73Gpao2lIdJq8RjnhnSPLZlhqhP+6025K4NSu
	EoK2K6IQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjIzF-00000000J10-3hON;
	Thu, 31 Dec 2026 16:26:45 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjIzE-00000000J0t-1Emy
	for linux-arm-kernel@lists.infradead.org;
	Thu, 31 Dec 2026 16:26:44 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 7F7DE60CED;
	Thu, 31 Dec 2026 16:26:43 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F2C91F000C4;
	Thu, 31 Dec 2026 16:26:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798734403;
	bh=sWAtwqZHEV6wIwW5ztx0e91Vf3lbNSmiFoKGfEPq054=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VA6vAVXF3Zc4huuwUyrkhe8p56VeegXISCnh5zbS2LMFT56yC28E6dG4lDn1i9xbT
	 m7ipT1U4kp+mwvnAkbvFyhTHSLRkx5MxjA46iG+ALaZ1wxDH3XxZ1WJhm78oyD6R4m
	 ufnZTthwO9UZghFbLfbpVQQaGiNPxFEUMr5j28sgwglyanHBWlLn5RdH0TLrHH8pdZ
	 8M7QLQLr9jWf9BukRkrrNxHq9YVPHAuIQp5/Tjyoou7V6k04mS2Qzdz2YKMLTvpkk7
	 AFuukRAWXup8y8mw5X+JBAe1UWYgv0nxPFGeBfIcssec+y773BR+TQ389gUttqGO2S
	 3y/pvTlDqGBLA==
Date: Thu, 31 Dec 2026 16:26:40 +0000
From: Sudeep Holla <sudeep.holla@kernel.org>
To: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Cc: linux-arm-kernel@lists.infradead.org,
	Sudeep Holla <sudeep.holla@kernel.org>
Subject: Re: [PATCH] firmware: arm_ffa: Register self handler for enumerated
 host
Message-ID: <20261231-miniature-uber-mouflon-b53feb@sudeepholla>
References: <20261223084552.1385151-1-jiangtianfeng@linux.alibaba.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261223084552.1385151-1-jiangtianfeng@linux.alibaba.com>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 23, 2026 at 04:45:52PM +0800, Jiangtian Feng wrote:
> The host partition can legally appear in PARTITION_INFO_GET. In that
> case ffa_setup_partitions() returns as soon as it finds the host XArray
> entry, without calling ffa_setup_host_partition(). Since the self
> schedule-receiver callback is registered only by the latter, an
> enumerated host is left with a NULL callback and its notification
> bitmap is not consumed.
> 
> Factor out self callback registration and use it for both an
> enumerated host device and a synthesized host device. Preserve cleanup
> on registration failure and keep notification-disabled setups
> unchanged.
> 
> Fixes: be61da938576 ("firmware: arm_ffa: Allow multiple UUIDs per partition to register SRI callback")
> Qoder, an AI coding assistant, helped identify and validate the issue.
> Direct production tests cover enumerated and synthetic hosts as well
> as notification-disabled setups. Real firmware was not tested.
> 
> Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
> ---
>  drivers/firmware/arm/ffa/driver.c | 43 ++++++++++++++++++++-----------
>  1 file changed, 28 insertions(+), 15 deletions(-)
> 

I think this can be simplified like the below change.

Regards,
Sudeep

-->8

diff --git a/drivers/firmware/arm/ffa/driver.c b/drivers/firmware/arm/ffa/driver.c
index e029ee0fef17..be9b82b2f3a8 100644
--- a/drivers/firmware/arm/ffa/driver.c
+++ b/drivers/firmware/arm/ffa/driver.c
@@ -1752,8 +1752,18 @@ static int ffa_setup_host_partition(int vm_id)
 {
        struct ffa_partition_info buf = { 0 };
        struct ffa_device *ffa_dev;
+       struct list_head *phead;
        int ret;

+       /* Check if the host is already added as part of partition info */
+       phead = xa_load(&drv_info->partition_info, drv_info->vm_id);
+       if (phead) {
+               struct ffa_dev_part_info *info;
+               info = list_first_entry(phead, struct ffa_dev_part_info, node);
+               ffa_dev = info->dev;
+               goto skip_fdev_reg;
+       }
+
        buf.id = vm_id;
        ffa_dev = ffa_device_register(&buf, &ffa_drv_ops, &ffa_pdev->dev);
        if (!ffa_dev) {
@@ -1766,6 +1776,7 @@ static int ffa_setup_host_partition(int vm_id)
        if (ret)
                return ret;

+skip_fdev_reg:
        if (ffa_notifications_disabled())
                return 0;

@@ -1850,15 +1861,7 @@ static int ffa_setup_partitions(void)

        kfree(pbuf);

-       /*
-        * Check if the host is already added as part of partition info
-        * No multiple UUID possible for the host, so just checking if
-        * there is an entry will suffice
-        */
-       if (xa_load(&drv_info->partition_info, drv_info->vm_id))
-               return 0;
-
-       /* Allocate for the host */
+       /* Set up the host partition */
        ret = ffa_setup_host_partition(drv_info->vm_id);
        if (ret)
                ffa_partitions_cleanup();


