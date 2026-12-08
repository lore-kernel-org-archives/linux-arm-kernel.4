Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53634606A686
	for <linux-arm-kernel@archiver.kernel.org>; Tue,  8 Dec 2026 18:24:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vmCOsq6S;
	dkim=pass (2048-bit key) header.d=wkennington-com.20260707.gappssmtp.com header.i=@wkennington-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=f1FgvVIn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:List-Subscribe:List-Help
	:List-Post:List-Archive:List-Unsubscribe:List-Id:Content-Transfer-Encoding:
	MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Reply-To:Content-Type:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Unsubscribe-Post:
	List-Owner; bh=dU315mrLVRdRxx+gsX54fjBz4oLo+BEPxCexkx9IyZY=; b=vmCOsq6SYuSoKY
	g5B58GmR3NQRjtc+uOls+HacEos0Rb0Pf+/XWMrPYpu79/yd+l13p2xUsJ6KWvy0h35X/j3SSHsui
	22MYCqenURfF1gcpzxiN6sO8yKHM4A4EVQ6uow0PQZ48JOeGaeAv4RIueSaHv0gRbl8w4efZeqv0Y
	cR1c5qjnD8XP7XNKpcRarSwKj0RTKL3iEmlW61qEJ3MIEGD7R9H7qyZXHDYAVvdsqM0p2g3iy/mTU
	FS23noqxN0CUqgHyvbrJMkNb6K0/lwFjfb0YOypX+tVRKLM+V4O3dYw1fJgGKcmwNuqqvfT/nstid
	LDIghmHckRdBuU4unuWw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazrb-00000009xrk-1bDH;
	Tue, 08 Dec 2026 18:24:31 +0000
Received: from mail-pf1-x42c.google.com ([2607:f8b0:4864:20::42c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xazrG-00000009xm8-3L1m
	for linux-arm-kernel@lists.infradead.org;
	Tue, 08 Dec 2026 18:24:12 +0000
Received: by mail-pf1-x42c.google.com with SMTP id d2e1a72fcca58-8e292a53ff5so87987b3a.0
        for <linux-arm-kernel@lists.infradead.org>; Tue, 08 Dec 2026 10:24:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington-com.20260707.gappssmtp.com; s=20260707; t=1796754250; x=1797359050; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dU315mrLVRdRxx+gsX54fjBz4oLo+BEPxCexkx9IyZY=;
        b=f1FgvVInmOtVdmrw16htHEv4Jau+IdPf6qQKNIrQOwjdjP4ZaZ7144Mi30SjRtY0DP
         06Z3Djd8DySdnpgIE68yGp9IWuNtxo/huxbio+XifKZsvo60K8Qc62O/eqUZcIQzXJzW
         sLa+ddGswThuuQBLGB1TnXWvJhvIJ7plNHIu54F1xAYR1i+AM4rdE8K+Zui4VapGFUYL
         G1KFzQMFJvWfdfeV0Qo6lpSFWYGojonboedr0HFbkS1kgdSdgbl5vqr1HhgCkWf7C8Y5
         YXX/lpaCW7S/d5rs8gVq09XcKZu3g/I/mYc4wh892vGBc373yDsnNG4RrwQtgfTxHxS4
         ucKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796754250; x=1797359050;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dU315mrLVRdRxx+gsX54fjBz4oLo+BEPxCexkx9IyZY=;
        b=GxgRKUlRwpAKYmULQauPyPXEWxnMn8nwdMDQcfHhUuJH8njbGCAGRleRONRp3GnDA3
         H4B7+yrZUcxta2O3Mg+KOev0JbjsZxdybPs6qMtroBfKtt74Gho5dDzek7vzKDILRFtr
         Ozzo4A03Vb4LIAk2qOhjvLWnJY6cjzX9OEeE4XjQvmv23tJ6lnJbZy34G6bjQksCM/NZ
         nvJrb6EUnZwWMQdV68WeM53Kj3kYCOlSVaoCaews4nj1uQPPv5IbNnOb39Yz9WJwqjSf
         obsHuSD4aK+eFIg2ER8uJDkCC9cH0Bm5uTAg2F3tSD1cUv74QEA5bP0Th4niNWrL5Nm2
         Q97A==
X-Forwarded-Encrypted: i=1; AL+hErEg/GuOjIMaz2z/lbPgmjrnb8m3FzbYrAALE9aJ+hR7kOAh9D1kh5/QxrDtyZ/Y51i1MTTjb/WFgeI8+Jl9V+36@lists.infradead.org
X-Gm-Message-State: APuU4Z/0S2ofFjNplRVSf46RzNzf8khB7f3OyVU+EfmCgWTP0KRENygL
	BY+crZsZdSKLWiNaQmkEYjfwMP9LwKbzw6qXd0P2e3/KzvEXNVkOpuYzsv43FiYVLLo=
X-Gm-Gg: AZFdTZdN6tlIHJAK3uHVAxQDB/RAu8HPesBaT/qOwRK+KPUgYg6rmVKnEJWbY2hY7FJ
	+tHIOECdUuSlcfSJ+behdcR4ZPiEJ7H08rfOaURnQntVkN17H0TzhMSrsxLDsAPtp/65zlHLanP
	Ng5DRBCCYwDKucEceik+NpeF9cpdHEs8SZmhdMeny7wscJWTX7Jq8MnYA/jSLn9+OXZN+gtxML7
	7/0D3AN5G9MbfkDqWzqbaDDaIeG0UCeVg6ccRro6kRTDO4YYmJri7hZA6OoqaaNX54ekKKRzxCq
	S9Cj3julSONTbgSx8ZW/0f1GXs22FGVoAskilGFQHQMZFsgHGT1iwSlhnyt0nmctPI/Ir7NsxlH
	KS81n6qCNopFuXNHHPZOa3CxKiO9IVYsGYFvwkpUacrGFxhvYwlP0MM3FgmQnNjjsXeFefGDCZX
	ATASwdFnwKawoX3k9aGIACVBiovC1fqYXQZfAPuewcxaTt+X3kuGF4lQSZaW7ON1cU0IYUT8+Z8
	b85QWf4bsY0p5RQEWZqrN0/t6eVeKVAMEddQ2C6JP2SrL/4Fe/tBs5UgG2ok/lZ005ojcqufOTM
	0WDgXsgLS74h6tlYkSud4aNrt45XN/PicC+Bk7GRAQPJGIpyHpx4DhbpMafZ8BwrITOcBeIHXm8
	AnbJnBcC5ScSqdqQl/OJK4lBgw/6JvbIFZWQ=
X-Received: by 2002:a05:6a00:13a2:b0:8df:f722:c19c with SMTP id d2e1a72fcca58-8e50088fb1fmr357355b3a.57.1796754249989;
        Tue, 08 Dec 2026 10:24:09 -0800 (PST)
Received: from wak.c.googlers.com.com (246.21.127.34.bc.googleusercontent.com. [34.127.21.246])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e4f88fcef6sm231503b3a.1.2026.12.08.10.24.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:24:09 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Corey Minyard <corey@minyard.net>
Cc: Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Avi Fishman <avifishman70@gmail.com>,
	Tomer Maimon <tmaimon77@gmail.com>,
	Tali Perry <tali.perry1@gmail.com>,
	Patrick Venture <venture@google.com>,
	Nancy Yuen <yuenn@google.com>,
	Benjamin Fair <benjaminfair@google.com>,
	openipmi-developer@lists.sourceforge.net,
	linux-arm-kernel@lists.infradead.org,
	linux-aspeed@lists.ozlabs.org,
	openbmc@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	"William A. Kennington III" <william@wkennington.com>
Subject: [PATCH 5/5] ipmi: kcs_bmc_cdev_ipmi: Refcount state across open files on remove
Date: Tue,  8 Dec 2026 18:24:04 +0000
Message-ID: <e1c268bcf82e2f12dfa9994609fb1a45c5eda4f5.1796754196.git.william@wkennington.com>
X-Mailer: git-send-email 2.56.0.567.gdb80ae8cd5-goog
In-Reply-To: <cover.1796754196.git.william@wkennington.com>
References: <cover.1796754196.git.william@wkennington.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_102410_851825_CCDFFD7B 
X-CRM114-Status: GOOD (  20.44  )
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

kcs_bmc_ipmi_remove_device() calls misc_deregister() and immediately
frees priv and its buffers via devm_kfree(), even if userspace still
holds an open file descriptor. misc_deregister() does not wait for open
files, so subsequent read(), write(), poll(), ioctl(), or release()
calls use freed priv memory and a dangling kcs_bmc_device pointer.
kcs_bmc_ipmi_release() also calls kcs_bmc_ipmi_force_abort() without
priv->lock, racing with IRQ handling.

Move priv, its buffers, and miscdev.name off devres onto a struct kref
acquired in open() (serialized against misc_deregister() by misc_mtx)
and released in release(), add_device() error paths, and
remove_device(). Serialize open(), release(), and remove_device()
hardware teardown with a dedicated dev_mutex, and gate IRQ event
processing on priv->active under priv->lock so release() aborts under
priv->lock and remove_device() clears priv->active and priv->client.dev
under priv->lock before kcs_bmc_disable_device() releases exclusive
kcs_bmc->client ownership to peer clients such as kcs_bmc_serio. On
removal, wake blocked readers and pollers, return -ENODEV from read(),
write(), and ioctl(), and report EPOLLHUP | EPOLLERR from poll().

Fixes: d4e7ac68f771 ("ipmi: kcs_bmc: Strip private client data from struct kcs_bmc")
Signed-off-by: William A. Kennington III <william@wkennington.com>
---
 drivers/char/ipmi/kcs_bmc_cdev_ipmi.c | 157 +++++++++++++++++++++-----
 1 file changed, 130 insertions(+), 27 deletions(-)

diff --git a/drivers/char/ipmi/kcs_bmc_cdev_ipmi.c b/drivers/char/ipmi/kcs_bmc_cdev_ipmi.c
index b303d5929..345c8099a 100644
--- a/drivers/char/ipmi/kcs_bmc_cdev_ipmi.c
+++ b/drivers/char/ipmi/kcs_bmc_cdev_ipmi.c
@@ -8,6 +8,7 @@
 #include <linux/errno.h>
 #include <linux/io.h>
 #include <linux/ipmi_bmc.h>
+#include <linux/kref.h>
 #include <linux/list.h>
 #include <linux/miscdevice.h>
 #include <linux/module.h>
@@ -68,10 +69,12 @@ enum kcs_ipmi_errors {
 
 struct kcs_bmc_ipmi {
 	struct list_head entry;
+	struct kref refcount;
 
 	struct kcs_bmc_client client;
 
 	spinlock_t lock;
+	bool active;
 
 	enum kcs_ipmi_phases phase;
 	enum kcs_ipmi_errors error;
@@ -86,6 +89,8 @@ struct kcs_bmc_ipmi {
 	u8  *data_out;
 
 	struct mutex mutex;
+	/* Serializes open/release/remove hardware detach without sleeping I/O */
+	struct mutex dev_mutex;
 	u8 *kbuffer;
 
 	struct miscdevice miscdev;
@@ -268,6 +273,10 @@ static irqreturn_t kcs_bmc_ipmi_event(struct kcs_bmc_client *client)
 		return IRQ_NONE;
 
 	spin_lock(&priv->lock);
+	if (!priv->active) {
+		spin_unlock(&priv->lock);
+		return IRQ_NONE;
+	}
 
 	status = kcs_bmc_read_status(client->dev);
 	if (status & KCS_STATUS_IBF) {
@@ -290,6 +299,19 @@ static const struct kcs_bmc_client_ops kcs_bmc_ipmi_client_ops = {
 	.event = kcs_bmc_ipmi_event,
 };
 
+static void kcs_bmc_ipmi_free(struct kref *ref)
+{
+	struct kcs_bmc_ipmi *priv = container_of(ref, struct kcs_bmc_ipmi, refcount);
+
+	mutex_destroy(&priv->dev_mutex);
+	mutex_destroy(&priv->mutex);
+	kfree(priv->miscdev.name);
+	kfree(priv->kbuffer);
+	kfree(priv->data_out);
+	kfree(priv->data_in);
+	kfree(priv);
+}
+
 static inline struct kcs_bmc_ipmi *to_kcs_bmc(struct file *filp)
 {
 	return container_of(filp->private_data, struct kcs_bmc_ipmi, miscdev);
@@ -298,8 +320,29 @@ static inline struct kcs_bmc_ipmi *to_kcs_bmc(struct file *filp)
 static int kcs_bmc_ipmi_open(struct inode *inode, struct file *filp)
 {
 	struct kcs_bmc_ipmi *priv = to_kcs_bmc(filp);
+	int rc;
+
+	mutex_lock(&priv->dev_mutex);
+	if (priv->active) {
+		mutex_unlock(&priv->dev_mutex);
+		return -EBUSY;
+	}
+
+	spin_lock_irq(&priv->lock);
+	priv->active = true;
+	spin_unlock_irq(&priv->lock);
+
+	rc = kcs_bmc_enable_device(priv->client.dev, &priv->client);
+	if (rc) {
+		spin_lock_irq(&priv->lock);
+		priv->active = false;
+		spin_unlock_irq(&priv->lock);
+	} else {
+		kref_get(&priv->refcount);
+	}
+	mutex_unlock(&priv->dev_mutex);
 
-	return kcs_bmc_enable_device(priv->client.dev, &priv->client);
+	return rc;
 }
 
 static __poll_t kcs_bmc_ipmi_poll(struct file *filp, poll_table *wait)
@@ -310,13 +353,26 @@ static __poll_t kcs_bmc_ipmi_poll(struct file *filp, poll_table *wait)
 	poll_wait(filp, &priv->queue, wait);
 
 	spin_lock_irq(&priv->lock);
-	if (priv->data_in_avail)
+	if (!priv->client.dev)
+		mask |= EPOLLHUP | EPOLLERR;
+	else if (priv->data_in_avail)
 		mask |= EPOLLIN;
 	spin_unlock_irq(&priv->lock);
 
 	return mask;
 }
 
+static bool kcs_bmc_ipmi_read_ready(struct kcs_bmc_ipmi *priv)
+{
+	bool ready;
+
+	spin_lock_irq(&priv->lock);
+	ready = priv->data_in_avail || !priv->client.dev;
+	spin_unlock_irq(&priv->lock);
+
+	return ready;
+}
+
 static ssize_t kcs_bmc_ipmi_read(struct file *filp, char __user *buf,
 			    size_t count, loff_t *ppos)
 {
@@ -325,13 +381,21 @@ static ssize_t kcs_bmc_ipmi_read(struct file *filp, char __user *buf,
 	size_t data_len;
 	ssize_t ret;
 
-	if (!(filp->f_flags & O_NONBLOCK))
-		wait_event_interruptible(priv->queue,
-					 priv->data_in_avail);
+	if (!(filp->f_flags & O_NONBLOCK)) {
+		ret = wait_event_interruptible(priv->queue,
+					       kcs_bmc_ipmi_read_ready(priv));
+		if (ret)
+			return ret;
+	}
 
 	mutex_lock(&priv->mutex);
 
 	spin_lock_irq(&priv->lock);
+	if (!priv->client.dev) {
+		spin_unlock_irq(&priv->lock);
+		ret = -ENODEV;
+		goto out_unlock;
+	}
 	data_avail = priv->data_in_avail;
 	if (data_avail) {
 		data_len = priv->data_in_idx;
@@ -345,14 +409,22 @@ static ssize_t kcs_bmc_ipmi_read(struct file *filp, char __user *buf,
 	}
 
 	if (count < data_len) {
-		pr_err("channel=%u with too large data : %zu\n",
-			priv->client.dev->channel, data_len);
+		u32 channel = 0;
 
 		spin_lock_irq(&priv->lock);
-		kcs_bmc_ipmi_force_abort(priv);
+		if (priv->client.dev) {
+			channel = priv->client.dev->channel;
+			kcs_bmc_ipmi_force_abort(priv);
+			ret = -EOVERFLOW;
+		} else {
+			ret = -ENODEV;
+		}
 		spin_unlock_irq(&priv->lock);
 
-		ret = -EOVERFLOW;
+		if (ret == -EOVERFLOW)
+			pr_err("channel=%u with too large data : %zu\n",
+			       channel, data_len);
+
 		goto out_unlock;
 	}
 
@@ -364,7 +436,9 @@ static ssize_t kcs_bmc_ipmi_read(struct file *filp, char __user *buf,
 	ret = data_len;
 
 	spin_lock_irq(&priv->lock);
-	if (priv->phase == KCS_PHASE_WRITE_DONE) {
+	if (!priv->client.dev) {
+		ret = -ENODEV;
+	} else if (priv->phase == KCS_PHASE_WRITE_DONE) {
 		priv->phase = KCS_PHASE_WAIT_READ;
 		priv->data_in_avail = false;
 		priv->data_in_idx = 0;
@@ -397,7 +471,9 @@ static ssize_t kcs_bmc_ipmi_write(struct file *filp, const char __user *buf,
 	}
 
 	spin_lock_irq(&priv->lock);
-	if (priv->phase == KCS_PHASE_WAIT_READ) {
+	if (!priv->client.dev) {
+		ret = -ENODEV;
+	} else if (priv->phase == KCS_PHASE_WAIT_READ) {
 		priv->phase = KCS_PHASE_READ;
 		priv->data_out_idx = 1;
 		priv->data_out_len = count;
@@ -422,6 +498,10 @@ static long kcs_bmc_ipmi_ioctl(struct file *filp, unsigned int cmd,
 	long ret = 0;
 
 	spin_lock_irq(&priv->lock);
+	if (!priv->client.dev) {
+		spin_unlock_irq(&priv->lock);
+		return -ENODEV;
+	}
 
 	switch (cmd) {
 	case IPMI_BMC_IOCTL_SET_SMS_ATN:
@@ -450,8 +530,17 @@ static int kcs_bmc_ipmi_release(struct inode *inode, struct file *filp)
 {
 	struct kcs_bmc_ipmi *priv = to_kcs_bmc(filp);
 
-	kcs_bmc_ipmi_force_abort(priv);
-	kcs_bmc_disable_device(priv->client.dev, &priv->client);
+	mutex_lock(&priv->dev_mutex);
+	if (priv->client.dev) {
+		spin_lock_irq(&priv->lock);
+		priv->active = false;
+		kcs_bmc_ipmi_force_abort(priv);
+		spin_unlock_irq(&priv->lock);
+		kcs_bmc_disable_device(priv->client.dev, &priv->client);
+	}
+	mutex_unlock(&priv->dev_mutex);
+
+	kref_put(&priv->refcount, kcs_bmc_ipmi_free);
 
 	return 0;
 }
@@ -474,33 +563,37 @@ static int kcs_bmc_ipmi_add_device(struct kcs_bmc_device *kcs_bmc)
 	struct kcs_bmc_ipmi *priv;
 	int rc;
 
-	priv = devm_kzalloc_obj(kcs_bmc->dev, *priv);
+	priv = kzalloc_obj(*priv);
 	if (!priv)
 		return -ENOMEM;
 
+	kref_init(&priv->refcount);
 	spin_lock_init(&priv->lock);
 	mutex_init(&priv->mutex);
+	mutex_init(&priv->dev_mutex);
 
 	init_waitqueue_head(&priv->queue);
 
 	priv->client.dev = kcs_bmc;
 	priv->client.ops = &kcs_bmc_ipmi_client_ops;
-	priv->data_in = devm_kmalloc(kcs_bmc->dev, KCS_MSG_BUFSIZ, GFP_KERNEL);
-	priv->data_out = devm_kmalloc(kcs_bmc->dev, KCS_MSG_BUFSIZ, GFP_KERNEL);
-	priv->kbuffer = devm_kmalloc(kcs_bmc->dev, KCS_MSG_BUFSIZ, GFP_KERNEL);
+	priv->data_in = kmalloc(KCS_MSG_BUFSIZ, GFP_KERNEL);
+	priv->data_out = kmalloc(KCS_MSG_BUFSIZ, GFP_KERNEL);
+	priv->kbuffer = kmalloc(KCS_MSG_BUFSIZ, GFP_KERNEL);
 
 	priv->miscdev.minor = MISC_DYNAMIC_MINOR;
-	priv->miscdev.name = devm_kasprintf(kcs_bmc->dev, GFP_KERNEL, "%s%u", DEVICE_NAME,
-					   kcs_bmc->channel);
-	if (!priv->data_in || !priv->data_out || !priv->kbuffer || !priv->miscdev.name)
-		return -EINVAL;
+	priv->miscdev.name = kasprintf(GFP_KERNEL, "%s%u", DEVICE_NAME,
+				       kcs_bmc->channel);
+	if (!priv->data_in || !priv->data_out || !priv->kbuffer || !priv->miscdev.name) {
+		rc = -ENOMEM;
+		goto err_put;
+	}
 
 	priv->miscdev.fops = &kcs_bmc_ipmi_fops;
 
 	rc = misc_register(&priv->miscdev);
 	if (rc) {
 		dev_err(kcs_bmc->dev, "Unable to register device: %d\n", rc);
-		return rc;
+		goto err_put;
 	}
 
 	spin_lock_irq(&kcs_bmc_ipmi_instances_lock);
@@ -510,6 +603,10 @@ static int kcs_bmc_ipmi_add_device(struct kcs_bmc_device *kcs_bmc)
 	dev_info(kcs_bmc->dev, "Initialised IPMI client for channel %d", kcs_bmc->channel);
 
 	return 0;
+
+err_put:
+	kref_put(&priv->refcount, kcs_bmc_ipmi_free);
+	return rc;
 }
 
 static int kcs_bmc_ipmi_remove_device(struct kcs_bmc_device *kcs_bmc)
@@ -530,11 +627,17 @@ static int kcs_bmc_ipmi_remove_device(struct kcs_bmc_device *kcs_bmc)
 		return -ENODEV;
 
 	misc_deregister(&priv->miscdev);
-	kcs_bmc_disable_device(priv->client.dev, &priv->client);
-	devm_kfree(kcs_bmc->dev, priv->kbuffer);
-	devm_kfree(kcs_bmc->dev, priv->data_out);
-	devm_kfree(kcs_bmc->dev, priv->data_in);
-	devm_kfree(kcs_bmc->dev, priv);
+
+	mutex_lock(&priv->dev_mutex);
+	spin_lock_irq(&priv->lock);
+	priv->active = false;
+	priv->client.dev = NULL;
+	spin_unlock_irq(&priv->lock);
+	kcs_bmc_disable_device(kcs_bmc, &priv->client);
+	mutex_unlock(&priv->dev_mutex);
+
+	wake_up_all(&priv->queue);
+	kref_put(&priv->refcount, kcs_bmc_ipmi_free);
 
 	return 0;
 }
-- 
2.56.1.987.g2ec0ab4260-goog


