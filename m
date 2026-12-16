Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E56606A321
	for <linux-arm-kernel@archiver.kernel.org>; Wed, 16 Dec 2026 16:43:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BdVco3g4;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BhLHrNYz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A3hw76kzN9JdlPTiENQZK61lAjkdSaZ8lEMZcUMTghQ=; b=BdVco3g4NyW2LXCzvpL1KefIR4
	mmjDLST2sj7gN716ooWI4qfqWaDvvKWXsdkG8nYZWVonxITqq9cFY+JYLYNMmGpvcx4hNCU1dXCD7
	KsjEicK7Lwu8iPwBbNWn7w5o45Sy+E9YfiNcciUicxI7EI+95Xxzq9oTRYtEielLQjCGG2DjuiRdi
	FmtB6UgFBjmCLjnev7ZBMj1ov/zGIuFsymsOnuM/3MJa+YPg41ShDuGxWtKtVxdQSyYc3V4achQnV
	IMaLHFbtRZosn0PbQVFFr4MINkyKpTGbSV4tsSTkrRUHDWFswoGbZrJcMKq43Q/b8f9G8vTtcPny1
	yqaS29nA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xds5l-0000000ESor-0wYw;
	Wed, 16 Dec 2026 16:43:01 +0000
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xds5c-0000000ESlR-0DxE
	for linux-arm-kernel@lists.infradead.org;
	Wed, 16 Dec 2026 16:42:56 +0000
Received: by mail-pg1-x52b.google.com with SMTP id 41be03b00d2f7-ce1b8d16c31so1147360a12.1
        for <linux-arm-kernel@lists.infradead.org>; Wed, 16 Dec 2026 08:42:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797439371; x=1798044171; darn=lists.infradead.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=A3hw76kzN9JdlPTiENQZK61lAjkdSaZ8lEMZcUMTghQ=;
        b=BhLHrNYzTYpnhlmfb5bt/ZbcAYr4+WfuV/sUkCVmpNAuwM1/gmHgaC0gF0z8Yholh4
         UbBIT38aczvG37wSIogVozJAc1TEJprgfBDdtxgZB6ZtxrQcQircxgz+jk2X0NSGdkHe
         AqMf7HFKJBRLF80jWk8t3qoIdY9IJJuXXlpl+U7F9ahOon8TESkZPk2c5fYnOW3vaziv
         m3oSJAKhlP625iZpS6loW7pudHlU34lWUYcPJ3hzBoyXJqrhZDce3fw04Ns10bBvqehl
         d1UwNAGseI1yqsDbHaaiQeDVU8TZcwv/aGZLG2uCT8zrU/ctk20aNZc0UfmhyBy4hvjW
         F0Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797439371; x=1798044171;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A3hw76kzN9JdlPTiENQZK61lAjkdSaZ8lEMZcUMTghQ=;
        b=sZU4CJB+/ZA3+DAeU5t7rG2TFtkCkF2PlJ4zQ6+p02WlWAO51g8etQgae3/4UXE+39
         nRzlW8lNWIYIxdj/Mpa11FuX7nmAovHmtn1jn1L1CmkEh8WMBNBC/ZnW9bT5/ZKkJsNf
         UsRup+ylNQ0Zk7+kPEii2KM1yAKWx1B0DQObqCGTxo3Zoe53/yCO44rhjk1FUu2qsS3h
         ugk01/23T9P00cS8XmWEnzIL4F4fh0rY8oW/iAmD+IezkhcR4DWBeSn6nWdAoqZ8nBGs
         0ivusD0BuCyWdJXA1+Wo0zbDb8whqu62HyoRjuog7QxVOJDYawPOCuZuRKKMbcPmyI+/
         ZVaQ==
X-Forwarded-Encrypted: i=1; AL+hErEcgNinExf0LOVwPW5g7ZnX26TOestE4/35lAJf6zbP0EPOJj1uGiZ85mRRWQ5ZVrAMIPAPdGQkRojU7xHXJ01L@lists.infradead.org
X-Gm-Message-State: AB4q+uEITE83CPqxcJfvjB/VR+CW8tCedjvdxg77bSA93kl6ZTO/4jBB
	ReM1zR69N0H/WZLEpToBTcmiWHtpYWt1THa7b9q94Udftc6oPeeQSgVcpgkoeX2tW94=
X-Gm-Gg: AZFdTZdficX/S9swknziX27Nuz03eYL3+Tp0sGlVxssjmrAkxZ9HUkdhUlVNS3L76jf
	11Cd9z8/84DIR1dI4fiaM0DqR9h6Ud4KFaLqiBJvSMrwM6cv+t5XwjJuA94ntv0ZD7E9YhZcUCA
	OBAnQ/9haMvazfx3zGvhl/pTCeK9xO/UeqP2P6C5SCCYB7b9I8mwzFDsCWvgXNnmLnSk3YPyhy9
	A+lGBqVRyITvvZZi3M0kc4wnDc/obknn0zvGKO4jFEauPOxfyLdYM7QQi5hGxfPrT3Z2VYsd5jP
	Zls5Ww4ts6D6mkyKpcpS+Be+M5P4vvgW0FRE6/RMC6mmIgnClFlyA7lDYYWmxrAmZ5PD9QlgCFX
	NM+lrDGHzBCrILcbcJwn2fkBynNRWsYs3khhYkZNOihYpp6vlCQA9Ah0N0hiEk3gYsbMmQKQjDl
	zSCWiEF7/G3FvDRscKme3h/pKBig5cDIW6A9zKQSgZrCuy94hFPSM0U0W5i/iREvWw982AKKtKU
	Jt/HSvpOAyYjJ3AoE9XbCQwGH18stGeXx8ckrS0OiZMf1qs9C4fjpnAIdn/0PovGX3aun0raFFY
	DCqogFwfu34Y7k3yikHz7vv2U5a+NmpERmcGUOPU3ZuhZ1P1FaURkSWGJPks/18UxY4juh28GEO
	2
X-Received: by 2002:a17:90b:390e:b0:3b4:f648:c41a with SMTP id 98e67ed59e1d1-3b94603617emr3044083a91.46.1797439370902;
        Wed, 16 Dec 2026 08:42:50 -0800 (PST)
Received: from p14s ([2604:3d09:148c:c800:b3af:73e7:7c28:beb0])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1b5ac1sm5535418b3a.42.2026.12.16.08.42.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:42:50 -0800 (PST)
Date: Wed, 16 Dec 2026 10:42:48 -0600
From: Mathieu Poirier <mathieu.poirier@linaro.org>
To: Ben Levinsky <ben.levinsky@amd.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Jassi Brar <jassisinghbrar@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, michal.simek@amd.com,
	tanmay.shah@amd.com, linux-remoteproc@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 4/4] remoteproc: amd_mbv_bram: Add RPMsg support
Message-ID: <ayK_iFlVOtlyLf4P@p14s>
References: <20261203175731.661503-1-ben.levinsky@amd.com>
 <20261203175731.661503-5-ben.levinsky@amd.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203175731.661503-5-ben.levinsky@amd.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_084252_184132_A45746AD 
X-CRM114-Status: GOOD (  37.68  )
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 09:57:31AM -0800, Ben Levinsky wrote:
> Add RPMsg support using the mailbox framework for virtqueue
> notifications and reserved memory regions for the vrings and buffer
> pool.  Both are optional, the driver can still be used to only load,
> start and stop the remote processor.
> 
> Received notifications are processed in a work item since the mailbox
> RX callback may run in atomic context and the virtio RPMsg receive path
> takes a mutex.
> 
> The mailbox client API doesn't provide stubs when MAILBOX is not
> enabled, hence the new Kconfig dependency.
> 
> Signed-off-by: Ben Levinsky <ben.levinsky@amd.com>
> ---
>  drivers/remoteproc/Kconfig              |   5 +
>  drivers/remoteproc/amd_mbv_bram_rproc.c | 295 +++++++++++++++++++++++-
>  2 files changed, 299 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/remoteproc/Kconfig b/drivers/remoteproc/Kconfig
> index 70dec8c3fe4e..2d3c51cbcbad 100644
> --- a/drivers/remoteproc/Kconfig
> +++ b/drivers/remoteproc/Kconfig
> @@ -26,10 +26,15 @@ config REMOTEPROC_CDEV
>  config AMD_MBV_BRAM_REMOTEPROC
>  	tristate "AMD MicroBlaze/V BRAM-based remoteproc support"
>  	depends on OF && COMMON_CLK && (GPIOLIB || COMPILE_TEST)
> +	depends on MAILBOX
>  	help
>  	  Say y or m here to support a MicroBlaze/V BRAM-based remote
>  	  processor managed through the remoteproc framework.
>  
> +	  RPMsg communication additionally needs the mailbox controller
> +	  referenced by the mboxes property, such as AMD_PL_MAILBOX, and
> +	  RPMSG_VIRTIO.
> +

Please remove.  

>  	  If unsure, say N.
>  
>  config IMX_REMOTEPROC
> diff --git a/drivers/remoteproc/amd_mbv_bram_rproc.c b/drivers/remoteproc/amd_mbv_bram_rproc.c
> index e4a103cf8455..0b54a6cc3e62 100644
> --- a/drivers/remoteproc/amd_mbv_bram_rproc.c
> +++ b/drivers/remoteproc/amd_mbv_bram_rproc.c
> @@ -15,14 +15,19 @@
>   * Reset is controlled via GPIO connected to Processor System Reset IP.
>   */
>  
> +#include <linux/bitmap.h>
>  #include <linux/clk.h>
>  #include <linux/dma-mapping.h>
>  #include <linux/gpio/consumer.h>
> +#include <linux/mailbox/zynqmp-ipi-message.h>
> +#include <linux/mailbox_client.h>
>  #include <linux/module.h>
>  #include <linux/of.h>
>  #include <linux/of_address.h>
> +#include <linux/of_reserved_mem.h>
>  #include <linux/platform_device.h>
>  #include <linux/remoteproc.h>
> +#include <linux/workqueue.h>
>  
>  #include "remoteproc_internal.h"
>  
> @@ -31,13 +36,266 @@
>   * @dev: device pointer
>   * @reset: GPIO descriptor for reset control (active-low)
>   * @clk: processor clock
> + * @rproc: remote processor instance
> + * @tx_client: mailbox client used for virtqueue kicks
> + * @rx_client: mailbox client used for remote notifications
> + * @tx_chan: transmit mailbox channel
> + * @rx_chan: receive mailbox channel
> + * @notify_msgs: persistent mailbox payload storage indexed by notify ID
> + * @pending_notify_ids: notifications awaiting process-context dispatch
> + * @rx_work: work item that dispatches received virtqueue notifications
>   */
>  struct amd_bram_rproc {
>  	struct device *dev;
>  	struct gpio_desc *reset;
>  	struct clk *clk;
> +	struct rproc *rproc;
> +	struct mbox_client tx_client;
> +	struct mbox_client rx_client;

Any specific reason to use two mbox_client rather than a single one for both
tx_chan and rx_chan?  I don't see one.

I will continue reviewing your work tomorrow.

Thanks,
Mathieu

> +	struct mbox_chan *tx_chan;
> +	struct mbox_chan *rx_chan;
> +	struct zynqmp_ipi_message *notify_msgs[256];
> +	DECLARE_BITMAP(pending_notify_ids, 256);
> +	struct work_struct rx_work;
>  };
>  
> +static void amd_bram_rproc_rx_work(struct work_struct *work)
> +{
> +	struct amd_bram_rproc *priv =
> +		container_of(work, struct amd_bram_rproc, rx_work);
> +	unsigned long notifyid;
> +
> +	for_each_set_bit(notifyid, priv->pending_notify_ids,
> +			 ARRAY_SIZE(priv->notify_msgs)) {
> +		clear_bit(notifyid, priv->pending_notify_ids);
> +		if (rproc_vq_interrupt(priv->rproc, notifyid) == IRQ_NONE)
> +			dev_dbg(priv->dev, "no virtqueue for notifyid %lu\n",
> +				notifyid);
> +	}
> +}
> +
> +static void amd_bram_rproc_rx_callback(struct mbox_client *client, void *msg)
> +{
> +	struct amd_bram_rproc *priv =
> +		container_of(client, struct amd_bram_rproc, rx_client);
> +	struct zynqmp_ipi_message *mb_msg = msg;
> +	size_t offset;
> +	u32 notifyid;
> +
> +	if (!msg) {
> +		dev_warn_ratelimited(priv->dev,
> +				     "received mailbox notification without data\n");
> +		return;
> +	}
> +
> +	/* Each notification is one 32-bit notify ID. */
> +	if (!mb_msg->len || mb_msg->len % sizeof(u32)) {
> +		dev_warn_ratelimited(priv->dev,
> +				     "malformed mailbox notification: %zu bytes\n",
> +				     mb_msg->len);
> +		return;
> +	}
> +
> +	for (offset = 0; offset < mb_msg->len; offset += sizeof(u32)) {
> +		memcpy(&notifyid, &mb_msg->data[offset], sizeof(notifyid));
> +		if (notifyid >= ARRAY_SIZE(priv->notify_msgs)) {
> +			dev_warn_ratelimited(priv->dev, "invalid notify id %u\n",
> +					     notifyid);
> +			continue;
> +		}
> +
> +		set_bit(notifyid, priv->pending_notify_ids);
> +	}
> +
> +	schedule_work(&priv->rx_work);
> +}
> +
> +static void amd_bram_rproc_kick(struct rproc *rproc, int vqid)
> +{
> +	struct amd_bram_rproc *priv = rproc->priv;
> +	struct zynqmp_ipi_message *msg;
> +	int ret;
> +
> +	if (!priv->tx_chan) {
> +		dev_warn_ratelimited(priv->dev,
> +				     "cannot kick vq%d: no TX mailbox\n", vqid);
> +		return;
> +	}
> +
> +	if (vqid < 0 || vqid >= ARRAY_SIZE(priv->notify_msgs)) {
> +		dev_err_ratelimited(priv->dev, "invalid notify id %d\n", vqid);
> +		return;
> +	}
> +
> +	/*
> +	 * The mailbox core queues message pointers. Keep each notification word
> +	 * in persistent storage until the controller reports TX completion.
> +	 */
> +	msg = priv->notify_msgs[vqid];
> +	msg->len = sizeof(u32);
> +	memcpy(msg->data, &vqid, sizeof(u32));
> +	/* Order writes to WC vring mappings before notifying the remote. */
> +	wmb();
> +	ret = mbox_send_message(priv->tx_chan, msg);
> +	if (ret < 0)
> +		dev_err_ratelimited(priv->dev, "failed to kick vq%d: %d\n",
> +				    vqid, ret);
> +}
> +
> +static void amd_bram_rproc_free_mboxes(struct amd_bram_rproc *priv)
> +{
> +	if (priv->rx_chan) {
> +		mbox_free_channel(priv->rx_chan);
> +		priv->rx_chan = NULL;
> +	}
> +	if (priv->tx_chan) {
> +		mbox_free_channel(priv->tx_chan);
> +		priv->tx_chan = NULL;
> +	}
> +}
> +
> +static int amd_bram_rproc_request_mboxes(struct amd_bram_rproc *priv)
> +{
> +	int ret;
> +
> +	/* Without mailboxes the driver supports load, start, and stop only. */
> +	if (!of_property_present(priv->dev->of_node, "mboxes"))
> +		return 0;
> +
> +	priv->tx_chan = mbox_request_channel_byname(&priv->tx_client, "tx");
> +	if (IS_ERR(priv->tx_chan)) {
> +		ret = PTR_ERR(priv->tx_chan);
> +		priv->tx_chan = NULL;
> +		return dev_err_probe(priv->dev, ret,
> +				     "failed to request tx mailbox\n");
> +	}
> +
> +	priv->rx_chan = mbox_request_channel_byname(&priv->rx_client, "rx");
> +	if (IS_ERR(priv->rx_chan)) {
> +		ret = PTR_ERR(priv->rx_chan);
> +		priv->rx_chan = NULL;
> +		mbox_free_channel(priv->tx_chan);
> +		priv->tx_chan = NULL;
> +		return dev_err_probe(priv->dev, ret,
> +				     "failed to request rx mailbox\n");
> +	}
> +
> +	return 0;
> +}
> +
> +static void amd_bram_rproc_release_mboxes(void *data)
> +{
> +	struct amd_bram_rproc *priv = data;
> +
> +	/*
> +	 * Free the channels before cancelling the receive work. RX channel
> +	 * shutdown disables the controller interrupt synchronously, so no
> +	 * notification can queue the work again once it has been cancelled.
> +	 */
> +	amd_bram_rproc_free_mboxes(priv);
> +	cancel_work_sync(&priv->rx_work);
> +}
> +
> +static int amd_bram_rproc_reserved_mem_count(struct amd_bram_rproc *priv)
> +{
> +	struct device_node *np = priv->dev->of_node;
> +
> +	if (!of_property_present(np, "memory-region"))
> +		return 0;
> +
> +	return of_reserved_mem_region_count(np);
> +}
> +
> +static int amd_bram_rproc_get_reserved_mem(struct amd_bram_rproc *priv, int i,
> +					   const char **name,
> +					   struct resource *res)
> +{
> +	struct device_node *np = priv->dev->of_node;
> +	int ret;
> +
> +	ret = of_property_read_string_index(np, "memory-region-names", i, name);
> +	if (ret)
> +		return dev_err_probe(priv->dev, ret,
> +				     "failed to read memory-region name %d\n", i);
> +
> +	ret = of_reserved_mem_region_to_resource(np, i, res);
> +	if (ret)
> +		return dev_err_probe(priv->dev, ret,
> +				     "failed to parse memory-region %d\n", i);
> +
> +	/* The remote uses the physical address as device address. */
> +	if (res->end > U32_MAX)
> +		return dev_err_probe(priv->dev, -EINVAL,
> +				     "memory-region %d %pR is above 4 GiB\n",
> +				     i, res);
> +
> +	return 0;
> +}
> +
> +/* Validate all regions so that nothing is registered if one is invalid. */
> +static int amd_bram_rproc_check_reserved_mem(struct amd_bram_rproc *priv)
> +{
> +	struct resource res;
> +	const char *name;
> +	int count;
> +	int ret;
> +	int i;
> +
> +	count = amd_bram_rproc_reserved_mem_count(priv);
> +	if (count < 0)
> +		return count;
> +
> +	for (i = 0; i < count; i++) {
> +		ret = amd_bram_rproc_get_reserved_mem(priv, i, &name, &res);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return 0;
> +}
> +
> +static int amd_bram_rproc_add_reserved_mem(struct rproc *rproc)
> +{
> +	struct amd_bram_rproc *priv = rproc->priv;
> +	struct rproc_mem_entry *mem;
> +	int count;
> +	int ret;
> +	int i;
> +
> +	count = amd_bram_rproc_reserved_mem_count(priv);
> +	if (count < 0)
> +		return count;
> +
> +	for (i = 0; i < count; i++) {
> +		struct resource res;
> +		const char *name;
> +
> +		ret = amd_bram_rproc_get_reserved_mem(priv, i, &name, &res);
> +		if (ret)
> +			return ret;
> +
> +		if (!strcmp(name, "vdev0buffer"))
> +			mem = rproc_of_resm_mem_entry_init(priv->dev, i,
> +							   resource_size(&res),
> +							   res.start, name);
> +		else
> +			mem = rproc_mem_entry_init(priv->dev, NULL,
> +						   (dma_addr_t)res.start,
> +						   resource_size(&res), res.start,
> +						   rproc_mem_entry_ioremap_wc,
> +						   rproc_mem_entry_iounmap,
> +						   "%s", name);
> +		if (!mem)
> +			return -ENOMEM;
> +
> +		rproc_add_carveout(rproc, mem);
> +		rproc_coredump_add_segment(rproc, res.start, resource_size(&res));
> +		dev_dbg(priv->dev, "reserved memory carveout %pR\n", &res);
> +	}
> +
> +	return 0;
> +}
> +
>  static int amd_bram_rproc_prepare(struct rproc *rproc)
>  {
>  	struct amd_bram_rproc *priv = rproc->priv;
> @@ -68,6 +326,10 @@ static int amd_bram_rproc_prepare(struct rproc *rproc)
>  		return ret;
>  	}
>  
> +	ret = amd_bram_rproc_check_reserved_mem(priv);
> +	if (ret)
> +		return ret;
> +
>  	mem = rproc_mem_entry_init(priv->dev, NULL, (dma_addr_t)res.start,
>  				   resource_size(&res), da,
>  				   rproc_mem_entry_ioremap_wc,
> @@ -79,7 +341,7 @@ static int amd_bram_rproc_prepare(struct rproc *rproc)
>  	rproc_add_carveout(rproc, mem);
>  	rproc_coredump_add_segment(rproc, da, resource_size(&res));
>  
> -	return 0;
> +	return amd_bram_rproc_add_reserved_mem(rproc);
>  }
>  
>  static int amd_bram_rproc_start(struct rproc *rproc)
> @@ -116,6 +378,9 @@ static int amd_bram_rproc_stop(struct rproc *rproc)
>  		dev_err(priv->dev, "failed to assert reset: %d\n", ret);
>  		return ret;
>  	}
> +	cancel_work_sync(&priv->rx_work);
> +	bitmap_zero(priv->pending_notify_ids,
> +		    ARRAY_SIZE(priv->notify_msgs));
>  
>  	/* Disable clock after asserting reset */
>  	clk_disable_unprepare(priv->clk);
> @@ -139,6 +404,8 @@ static const struct rproc_ops amd_bram_rproc_ops = {
>  	.sanity_check	= rproc_elf_sanity_check,
>  	.get_boot_addr	= rproc_elf_get_boot_addr,
>  	.parse_fw	= amd_bram_rproc_parse_fw,
> +	.find_loaded_rsc_table = rproc_elf_find_loaded_rsc_table,
> +	.kick		= amd_bram_rproc_kick,
>  };
>  
>  static int amd_bram_rproc_probe(struct platform_device *pdev)
> @@ -148,6 +415,7 @@ static int amd_bram_rproc_probe(struct platform_device *pdev)
>  	const char *fw_name = NULL;
>  	struct rproc *rproc;
>  	int ret;
> +	int i;
>  
>  	ret = rproc_of_parse_firmware(dev, 0, &fw_name);
>  	if (ret < 0 && ret != -EINVAL)
> @@ -161,6 +429,8 @@ static int amd_bram_rproc_probe(struct platform_device *pdev)
>  
>  	priv = rproc->priv;
>  	priv->dev = dev;
> +	priv->rproc = rproc;
> +	INIT_WORK(&priv->rx_work, amd_bram_rproc_rx_work);
>  
>  	/* Get the processor clock */
>  	priv->clk = devm_clk_get(dev, NULL);
> @@ -178,6 +448,29 @@ static int amd_bram_rproc_probe(struct platform_device *pdev)
>  		return dev_err_probe(dev, PTR_ERR(priv->reset),
>  				     "failed to get reset gpio\n");
>  
> +	priv->tx_client.dev = dev;
> +	priv->tx_client.tx_block = false;
> +	priv->tx_client.knows_txdone = false;
> +	priv->rx_client.dev = dev;
> +	priv->rx_client.rx_callback = amd_bram_rproc_rx_callback;
> +	for (i = 0; i < ARRAY_SIZE(priv->notify_msgs); i++) {
> +		priv->notify_msgs[i] =
> +			devm_kzalloc(dev, struct_size(priv->notify_msgs[i],
> +						      data, sizeof(u32)),
> +				     GFP_KERNEL);
> +		if (!priv->notify_msgs[i])
> +			return -ENOMEM;
> +	}
> +
> +	ret = amd_bram_rproc_request_mboxes(priv);
> +	if (ret)
> +		return ret;
> +
> +	/* Registered before the rproc, so it runs after the rproc is stopped. */
> +	ret = devm_add_action_or_reset(dev, amd_bram_rproc_release_mboxes, priv);
> +	if (ret)
> +		return ret;
> +
>  	rproc->auto_boot = false;
>  
>  	ret = dma_set_mask_and_coherent(dev, DMA_BIT_MASK(64));
> -- 
> 2.34.1
> 

